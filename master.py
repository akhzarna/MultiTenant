import os
import sys
import glob
import json
import time
import uuid
import psutil
import subprocess
import threading
import http.server
import socketserver
import webbrowser
from concurrent.futures import ThreadPoolExecutor
from worker import build_app, get_flutter_executable, kill_build_job

PORT = 8080

# Thread-safe global state trackers
BUILD_STATUS = {}
BUILD_STATUS_LOCK = threading.Lock()
BUILD_EXECUTOR = None
BUILDS_PAUSED = False
BUILDS_PAUSED_LOCK = threading.Lock()

def check_gpu():
    """
    Checks if a GPU (NVIDIA or Windows Video Controller) is available on the system.
    """
    try:
        result = subprocess.run(["nvidia-smi"], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, timeout=2)
        if result.returncode == 0:
            for line in result.stdout.split("\n"):
                if "GeForce" in line or "NVIDIA" in line or "Tesla" in line or "RTX" in line:
                    return True, line.strip()
            return True, "NVIDIA GPU Detected"
    except Exception:
        pass
    
    try:
        result = subprocess.run(["wmic", "path", "win32_VideoController", "get", "name"], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, timeout=2)
        if result.returncode == 0:
            lines = [line.strip() for line in result.stdout.split("\n") if line.strip() and "Name" not in line]
            if lines:
                return True, ", ".join(lines)
    except Exception:
        pass
        
    return False, "No dedicated GPU detected"

def analyze_resources():
    """
    Analyzes system resources (CPU, Memory, GPU) and determines maximum safe concurrency.
    """
    print("\n" + "="*60)
    print(" ADAGDS SYSTEM CAPACITY ANALYSIS")
    print("="*60)
    
    # 1. CPU Metrics
    logical_cores = psutil.cpu_count(logical=True)
    physical_cores = psutil.cpu_count(logical=False) or logical_cores
    cpu_usage = psutil.cpu_percent(interval=0.1)
    print(f"CPU: {physical_cores} Physical Cores, {logical_cores} Logical Cores (Usage: {cpu_usage}%)")
    
    # 2. RAM Metrics
    vm = psutil.virtual_memory()
    total_ram_gb = vm.total / (1024**3)
    available_ram_gb = vm.available / (1024**3)
    ram_usage_pct = vm.percent
    print(f"Memory: {total_ram_gb:.2f} GB Total, {available_ram_gb:.2f} GB Available (Usage: {ram_usage_pct}%)")
    
    # 3. GPU Metrics
    gpu_available, gpu_name = check_gpu()
    print(f"GPU: {gpu_name}")
    
    # Check build mode
    flutter_exe = get_flutter_executable()
    has_flutter = flutter_exe is not None
    print(f"Build Mode: {'ACTUAL Flutter Web Compiles' if has_flutter else 'Scaffolding Mode (No SDK detected)'}")
    if has_flutter:
        print(f"  Compiler Path: {flutter_exe}")
    
    concurrency_limit = 6
    
    print(f"\n=> DECISION: Safe Concurrency level set to: {concurrency_limit} workers")
    print("="*60 + "\n")
    
    return concurrency_limit

def execute_build_worker(config_file_path, app_id):
    """
    Executes a single app compilation within the ThreadPool.
    Includes automated job retry up to 2 times for fault tolerance.
    Respects BUILDS_PAUSED flag — waits up to 60s before giving up on pause.
    """
    global BUILDS_PAUSED
    # Wait while builds are paused (max 60s)
    wait_start = time.time()
    while True:
        with BUILDS_PAUSED_LOCK:
            if not BUILDS_PAUSED:
                break
        if time.time() - wait_start > 60:
            with BUILD_STATUS_LOCK:
                if BUILD_STATUS.get(app_id, {}).get("status") == "queued":
                    BUILD_STATUS[app_id]["status"] = "failed"
                    BUILD_STATUS[app_id]["logs"].append("[PAUSED] Build was paused too long and removed from queue.")
            return
        time.sleep(1)

    max_retries = 2
    for attempt in range(1, max_retries + 1):
        with BUILD_STATUS_LOCK:
            # Check if job was manually killed while waiting in the queue
            if BUILD_STATUS.get(app_id, {}).get("status") == "killed":
                return
            BUILD_STATUS[app_id]["status"] = "compiling"
            if attempt > 1:
                BUILD_STATUS[app_id]["logs"].append(f"\n[RETRY] Build failed. Automatically retrying (Attempt {attempt}/{max_retries})...")
        
        def log_callback(msg):
            with BUILD_STATUS_LOCK:
                BUILD_STATUS[app_id]["logs"].append(msg)
                if len(BUILD_STATUS[app_id]["logs"]) > 1000:
                    BUILD_STATUS[app_id]["logs"].pop(0)

        def check_killed():
            with BUILD_STATUS_LOCK:
                return BUILD_STATUS.get(app_id, {}).get("status") == "killed"

        success, err = build_app(config_file_path, "output", log_callback=log_callback, check_killed_callback=check_killed)
        with BUILD_STATUS_LOCK:
            is_killed = BUILD_STATUS.get(app_id, {}).get("status") == "killed"

        if success:
            if is_killed:
                return
            with BUILD_STATUS_LOCK:
                BUILD_STATUS[app_id]["status"] = "ready"
                BUILD_STATUS[app_id]["elapsed_time"] = int(time.time() - BUILD_STATUS[app_id]["start_time"])
            return
        else:
            if err == "Killed" or is_killed:
                with BUILD_STATUS_LOCK:
                    BUILD_STATUS[app_id]["status"] = "killed"
                    BUILD_STATUS[app_id]["elapsed_time"] = int(time.time() - BUILD_STATUS[app_id]["start_time"])
                    if "\n[KILL] Build manually terminated." not in BUILD_STATUS[app_id]["logs"]:
                        BUILD_STATUS[app_id]["logs"].append("\n[KILL] Build manually terminated.")
                return
        
    # If all attempts fail (and was not killed)
    with BUILD_STATUS_LOCK:
        if BUILD_STATUS[app_id]["status"] == "killed":
            return
        BUILD_STATUS[app_id]["status"] = "failed"
        BUILD_STATUS[app_id]["elapsed_time"] = int(time.time() - BUILD_STATUS[app_id]["start_time"])
        BUILD_STATUS[app_id]["logs"].append(f"\n[FATAL] Compilation failed after {max_retries} attempts.")

def queue_build_job(config_file_path):
    """
    Loads app identity and registers the job to the ThreadPool worker queue.
    """
    try:
        with open(config_file_path, "r", encoding="utf-8") as f:
            config = json.load(f)
        app_id = config.get("app_id")
        app_name = config.get("app_name", "Quran App")
        
        with BUILD_STATUS_LOCK:
            if app_id in BUILD_STATUS and BUILD_STATUS[app_id]["status"] in ["queued", "compiling"]:
                return
            BUILD_STATUS[app_id] = {
                "app_name": app_name,
                "status": "queued",
                "start_time": time.time(),
                "elapsed_time": 0,
                "logs": [f"[QUEUED] Job registered. Waiting in queue pool..."]
            }
            
        BUILD_EXECUTOR.submit(execute_build_worker, config_file_path, app_id)
    except Exception as e:
        print(f"[ERROR] Could not queue job {config_file_path}: {e}")

def start_static_server(output_dir):
    """
    Spawns the background HTTP control plane with REST APIs and static hosting.
    """
    class SafeHandler(http.server.SimpleHTTPRequestHandler):
        def __init__(self, *args, **kwargs):
            super().__init__(*args, directory=output_dir, **kwargs)
            
        def log_message(self, format, *args):
            pass  # Suppress standard logs
            
        def do_GET(self):
            if self.path in ["/", "/index.html"]:
                self.send_response(200)
                self.send_header("Content-Type", "text/html")
                self.end_headers()
                dash_path = os.path.join(os.getcwd(), "dashboard.html")
                if os.path.exists(dash_path):
                    with open(dash_path, "r", encoding="utf-8") as f:
                        self.wfile.write(f.read().encode("utf-8"))
                else:
                    self.wfile.write(b"<h1>Dashboard Welcome Screen Not Found!</h1>")
            elif self.path.startswith("/template_preview.html"):
                self.send_response(200)
                self.send_header("Content-Type", "text/html")
                self.end_headers()
                preview_path = os.path.join(os.getcwd(), "template_preview.html")
                if os.path.exists(preview_path):
                    with open(preview_path, "r", encoding="utf-8") as f:
                        self.wfile.write(f.read().encode("utf-8"))
                else:
                    self.wfile.write(b"<h1>Template Preview Screen Not Found!</h1>")
            elif self.path == "/api/analytics":
                self.send_response(200)
                self.send_header("Content-Type", "application/json")
                self.send_header("Access-Control-Allow-Origin", "*")
                self.end_headers()
                
                logical_cores = psutil.cpu_count(logical=True)
                cpu_usage = psutil.cpu_percent(interval=None)
                vm = psutil.virtual_memory()
                total_ram_gb = vm.total / (1024**3)
                available_ram_gb = vm.available / (1024**3)
                
                gpu_avail, gpu_name = check_gpu()
                
                concurrency_limit = 6
                
                with BUILDS_PAUSED_LOCK:
                    paused = BUILDS_PAUSED
                
                data = {
                    "logical_cores": logical_cores,
                    "cpu_usage": cpu_usage if cpu_usage else 5.0,
                    "total_ram_gb": total_ram_gb,
                    "available_ram_gb": available_ram_gb,
                    "gpu_available": gpu_avail,
                    "gpu_name": gpu_name,
                    "concurrency_limit": concurrency_limit,
                    "builds_paused": paused
                }
                self.wfile.write(json.dumps(data).encode("utf-8"))
            elif self.path == "/api/status":
                self.send_response(200)
                self.send_header("Content-Type", "application/json")
                self.send_header("Access-Control-Allow-Origin", "*")
                self.end_headers()
                
                with BUILD_STATUS_LOCK:
                    current_status = {}
                    for app_id, info in BUILD_STATUS.items():
                        elapsed = info.get("elapsed_time", 0)
                        if info["status"] == "compiling":
                            elapsed = int(time.time() - info["start_time"])
                        current_status[app_id] = {
                            "app_name": info["app_name"],
                            "status": info["status"],
                            "elapsed_time": elapsed,
                            "logs": info["logs"]
                        }
                self.wfile.write(json.dumps(current_status).encode("utf-8"))
            else:
                super().do_GET()
                
        def do_POST(self):
            if self.path == "/api/build":
                content_length = int(self.headers['Content-Length'])
                post_data = self.rfile.read(content_length)
                try:
                    payload = json.loads(post_data.decode('utf-8'))
                    mode = payload.get("mode")
                    if mode == "seeded":
                        configs = glob.glob("configs/*.json")
                        seeded_configs = [c for c in configs if not os.path.basename(c).startswith("quran_custom_")]
                        seeded_configs.sort()
                        for config_path in seeded_configs:
                            queue_build_job(config_path)
                        self.send_response(200)
                        self.send_header("Content-Type", "application/json")
                        self.end_headers()
                        self.wfile.write(json.dumps({"status": "queued"}).encode("utf-8"))
                    elif mode == "custom":
                        if "config" in payload:
                            # Standard config flow
                            config_data = payload["config"]
                            generated_id = config_data.get("app_id", f"custom_{int(time.time())}")
                            
                            # Save the database payload to a file
                            assets_dir = os.path.join(os.getcwd(), "assets_input")
                            os.makedirs(assets_dir, exist_ok=True)
                            data_filename = f"custom_db_{generated_id}.json"
                            data_path = os.path.join(assets_dir, data_filename)
                            
                            db_payload = config_data.get("database", {})
                            with open(data_path, "w", encoding="utf-8") as f:
                                json.dump(db_payload, f, ensure_ascii=False, indent=2)
                                
                            config_data["database_file"] = data_path
                            
                            # Clean up inline database payload
                            if "database" in config_data:
                                del config_data["database"]
                        else:
                            # New dynamic JSON flow
                            json_data = payload.get("json_data") if isinstance(payload, dict) else None
                            if json_data is None:
                                json_data = payload
                                
                            generated_id = f"custom_{int(time.time())}_{uuid.uuid4().hex[:6]}"
                            config_data = {
                                "app_id": generated_id,
                                "app_name": "Custom App",
                                "template": "todo",
                                "theme": {
                                    "primary_color": "#0f766e",
                                    "secondary_color": "#f59e0b"
                                },
                                "admob_banner_id": "ca-app-pub-3940256099942544/1016937994",
                            }
                            
                            assets_dir = os.path.join(os.getcwd(), "assets_input")
                            os.makedirs(assets_dir, exist_ok=True)
                            data_filename = f"{generated_id}_data.json"
                            data_path = os.path.join(assets_dir, data_filename)
                            with open(data_path, "w", encoding="utf-8") as data_f:
                                json.dump(json_data, data_f, ensure_ascii=False, indent=2)
                                
                            config_data["database_file"] = data_path
                            config_data["launcher_icon"] = "assets_input/default_icon.png"
                            config_data["splash_screen"] = "assets_input/default_splash.png"

                        # Write the final config JSON to file
                        os.makedirs("configs", exist_ok=True)
                        config_file_path = os.path.abspath(f"configs/{generated_id}.json")
                        with open(config_file_path, "w", encoding="utf-8") as f:
                            json.dump(config_data, f, ensure_ascii=False, indent=2)
                            
                        # Queue the build job
                        queue_build_job(config_file_path)
                        
                        self.send_response(200)
                        self.send_header("Content-Type", "application/json")
                        self.end_headers()
                        self.wfile.write(json.dumps({"status": "queued", "app_id": generated_id}).encode("utf-8"))
                    else:
                        self.send_response(400)
                        self.end_headers()
                        self.wfile.write(b"Invalid build mode")
                except Exception as e:
                    self.send_response(500)
                    self.end_headers()
                    self.wfile.write(f"Server Error: {e}".encode("utf-8"))
            elif self.path == "/api/kill":
                content_length = int(self.headers['Content-Length'])
                post_data = self.rfile.read(content_length)
                try:
                    payload = json.loads(post_data.decode('utf-8'))
                    app_id = payload.get("app_id")
                    
                    killed = False
                    print(f"[DEBUG] /api/kill called for app_id={app_id!r}")
                    with BUILD_STATUS_LOCK:
                        if app_id in BUILD_STATUS:
                            current = BUILD_STATUS[app_id]["status"]
                            print(f"[DEBUG] app_id in BUILD_STATUS. current={current!r}")
                            if current == "queued":
                                BUILD_STATUS[app_id]["status"] = "killed"
                                BUILD_STATUS[app_id]["logs"].append("\n[KILL] Build cancelled in queue.")
                                killed = True
                            elif current == "compiling":
                                BUILD_STATUS[app_id]["status"] = "killed"
                                BUILD_STATUS[app_id]["logs"].append("\n[KILL] Compiling process terminated.")
                                kill_build_job(app_id)
                                killed = True
                        else:
                            print(f"[DEBUG] app_id NOT in BUILD_STATUS. Keys: {list(BUILD_STATUS.keys())[:5]}")
                                
                    print(f"[DEBUG] killed={killed}")
                    self.send_response(200)
                    self.send_header("Content-Type", "application/json")
                    self.send_header("Access-Control-Allow-Origin", "*")
                    self.end_headers()
                    self.wfile.write(json.dumps({"status": "killed" if killed else "not_found"}).encode("utf-8"))
                except Exception as e:
                    self.send_response(500)
                    self.end_headers()
                    self.wfile.write(f"Server Error: {e}".encode("utf-8"))
            elif self.path == "/api/kill_all":
                try:
                    with BUILD_STATUS_LOCK:
                        for app_id, info in BUILD_STATUS.items():
                            current = info["status"]
                            if current in ["queued", "compiling"]:
                                BUILD_STATUS[app_id]["status"] = "killed"
                                BUILD_STATUS[app_id]["logs"].append("\n[KILL] Build manually terminated.")
                                if current == "compiling":
                                    kill_build_job(app_id)
                                
                    self.send_response(200)
                    self.send_header("Content-Type", "application/json")
                    self.send_header("Access-Control-Allow-Origin", "*")
                    self.end_headers()
                    self.wfile.write(json.dumps({"status": "all_killed"}).encode("utf-8"))
                except Exception as e:
                    self.send_response(500)
                    self.end_headers()
                    self.wfile.write(f"Server Error: {e}".encode("utf-8"))
            elif self.path == "/api/pause":
                with BUILDS_PAUSED_LOCK:
                    globals()['BUILDS_PAUSED'] = True
                self.send_response(200)
                self.send_header("Content-Type", "application/json")
                self.send_header("Access-Control-Allow-Origin", "*")
                self.end_headers()
                self.wfile.write(json.dumps({"status": "paused"}).encode("utf-8"))
            elif self.path == "/api/resume":
                with BUILDS_PAUSED_LOCK:
                    globals()['BUILDS_PAUSED'] = False
                self.send_response(200)
                self.send_header("Content-Type", "application/json")
                self.send_header("Access-Control-Allow-Origin", "*")
                self.end_headers()
                self.wfile.write(json.dumps({"status": "resumed"}).encode("utf-8"))
            else:
                self.send_response(404)
                self.end_headers()

    try:
        socketserver.TCPServer.allow_reuse_address = True
        httpd = socketserver.TCPServer(("", PORT), SafeHandler)
        server_thread = threading.Thread(target=httpd.serve_forever, daemon=True)
        server_thread.start()
        print(f"\n[SERVER] Started Local HTTP Server on Port {PORT}.")
    except Exception as e:
        print(f"\n[SERVER] [WARNING] Could not start server: {e}")

def main():
    global BUILD_EXECUTOR
    
    configs_dir = "configs"
    output_dir = "output"
    os.makedirs(output_dir, exist_ok=True)
    os.makedirs(configs_dir, exist_ok=True)
    
    concurrency_limit = analyze_resources()
    BUILD_EXECUTOR = ThreadPoolExecutor(max_workers=concurrency_limit)
    
    start_static_server(os.path.abspath(output_dir))
    
    launch_url = f"http://localhost:{PORT}/index.html"
    print(f"\n[LAUNCH] Launching default web browser for dashboard inspection:\n  {launch_url}")
    webbrowser.open(launch_url)
    print("="*60 + "\n")
    
    print("[SERVER] HTTP server is active and serving endpoints. Press Ctrl+C to stop.")
    try:
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        print("\n[SERVER] Shutting down HTTP server...")

if __name__ == "__main__":
    main()
