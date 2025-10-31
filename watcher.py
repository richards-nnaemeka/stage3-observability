#!/usr/bin/env python3
import time
import sys

print("Log Watcher: Started monitoring Nginx logs")

try:
    with open("/var/log/nginx/access.log", "r") as f:
        f.seek(0, 2)
        line_count = 0
        error_count = 0
        
        while True:
            line = f.readline()
            if line:
                line_count += 1
                
                # Check for errors
                if " 500 " in line or " 502 " in line:
                    error_count += 1
                
                # Check for pool changes
                if "blue" in line:
                    print(f"Request to blue pool - Line {line_count}")
                elif "green" in line:
                    print(f"Request to green pool - Line {line_count}")
                
                # Alert on error rate
                if line_count % 20 == 0 and line_count > 0:
                    error_rate = (error_count / line_count) * 100
                    if error_rate > 2.0:
                        print(f"ALERT: High error rate {error_rate:.1f}%")
                
            time.sleep(0.1)
except Exception as e:
    print(f"Error: {e}")
    time.sleep(5)
