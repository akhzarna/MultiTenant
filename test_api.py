import urllib.request
import time
import json

try:
    data = b'{"mode": "seeded"}'
    req = urllib.request.Request('http://localhost:8080/api/build', data=data, headers={'Content-Type': 'application/json'}, method='POST')
    res = urllib.request.urlopen(req)
    print('Build:', res.read().decode())
    
    time.sleep(2)
    
    # Get status
    req_status = urllib.request.Request('http://localhost:8080/api/status')
    res_status = urllib.request.urlopen(req_status)
    status_data = json.loads(res_status.read().decode())
    print('Status:')
    for k, v in status_data.items():
        print(f"  {k}: {v['status']}")
        if v['status'] in ['compiling', 'queued']:
            print(f"    Killing {k}...")
            kill_data = json.dumps({"app_id": k}).encode()
            req_kill = urllib.request.Request('http://localhost:8080/api/kill', data=kill_data, headers={'Content-Type': 'application/json'}, method='POST')
            res_kill = urllib.request.urlopen(req_kill)
            print('    Kill result:', res_kill.read().decode())
except Exception as e:
    print('Error:', e)
