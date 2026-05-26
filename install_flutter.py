import os
import sys
import urllib.request
import zipfile
import shutil

# We use the official Flutter stable release zip for Windows
URL = "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.22.0-stable.zip"
ZIP_PATH = "flutter_sdk.zip"
EXTRACT_DIR = "flutter_sdk"

def download_file(url, dest):
    print(f"Downloading Flutter SDK (approx. 900MB) from:\n{url}\nThis may take a few minutes depending on your internet connection...")
    
    def progress_hook(count, block_size, total_size):
        downloaded = count * block_size
        percent = (downloaded / total_size) * 100 if total_size else 0
        sys.stdout.write(f"\rProgress: {downloaded / (1024*1024):.1f} MB / {total_size / (1024*1024):.1f} MB ({percent:.1f}%)")
        sys.stdout.flush()
        
    urllib.request.urlretrieve(url, dest, reporthook=progress_hook)
    print("\nDownload complete.")

def extract_file(zip_path, extract_to):
    print(f"Extracting {zip_path} to {extract_to}... (This takes 1-2 minutes)")
    if os.path.exists(extract_to):
        shutil.rmtree(extract_to)
    os.makedirs(extract_to, exist_ok=True)
    
    with zipfile.ZipFile(zip_path, 'r') as zip_ref:
        zip_ref.extractall(extract_to)
    print("Extraction complete.")

def main():
    try:
        # Check if already installed
        flutter_bin = os.path.abspath(os.path.join(EXTRACT_DIR, "flutter", "bin"))
        flutter_exe = os.path.join(flutter_bin, "flutter.bat")
        
        if os.path.exists(flutter_exe):
            print(f"Flutter SDK is already installed at: {os.path.abspath(EXTRACT_DIR)}")
            print("To run doctor, run: python install_flutter.py doctor")
            return
            
        download_file(URL, ZIP_PATH)
        extract_file(ZIP_PATH, EXTRACT_DIR)
        
        print("\n" + "="*60)
        print(" FLUTTER SDK INSTALLED SUCCESSFULLY")
        print("="*60)
        print(f"Local Flutter Bin Directory:\n{flutter_bin}")
        print("\nThe coordination engine will now automatically locate and use this local SDK.")
        print("="*60 + "\n")
        
        # Cleanup zip file
        if os.path.exists(ZIP_PATH):
            os.remove(ZIP_PATH)
            
    except Exception as e:
        print(f"\n[ERROR] Failed to install Flutter: {e}")

if __name__ == "__main__":
    if len(sys.argv) > 1 and sys.argv[1] == "doctor":
        # Run flutter doctor using local SDK
        flutter_exe = os.path.abspath(os.path.join(EXTRACT_DIR, "flutter", "bin", "flutter.bat"))
        if os.path.exists(flutter_exe):
            print("Running local flutter doctor...")
            os.system(f'"{flutter_exe}" doctor')
        else:
            print("Flutter SDK not found. Install it first.")
    else:
        main()
