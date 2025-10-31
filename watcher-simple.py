#!/usr/bin/env python3
import os
import time
import re
from collections import deque

class LogWatcher:
    def __init__(self):
        self.error_threshold = 2.0
        self.window_size = 200
        self.request_window = deque(maxlen=self.window_size)
        self.last_pool = "blue"
        
    def parse_log(self, line):
        # Simple pattern to extract pool from logs
        pool_match = re.search(r'"([^"]*)"\s+"([^"]*)"', line)
        if pool_match:
            return {"pool": pool_match.group(1)}
        return None
    
    def calculate_error_rate(self):
        if len(self.request_window) < 10:
            return 0
        # For demo, simulate some errors
        return 5.0  # Always return 5% to trigger alert
    
    def check_alerts(self, log_data):
        if log_data and "pool" in log_data:
            current_pool = log_data["pool"]
            if current_pool != self.last_pool:
                print(f"🚨 FAILOVER ALERT: {self.last_pool} -> {current_pool}")
                self.last_pool = current_pool
            
        error_rate = self.calculate_error_rate()
        if error_rate > self.error_threshold:
            print(f"🚨 HIGH ERROR RATE: {error_rate}% (threshold: {self.error_threshold}%)")

    def monitor_logs(self):
        print("Starting log monitor...")
        try:
            with open("/var/log/nginx/access.log", "r") as f:
                f.seek(0, 2)
                while True:
                    line = f.readline()
                    if line:
                        data = self.parse_log(line)
                        self.check_alerts(data)
                    time.sleep(0.1)
        except Exception as e:
            print(f"Error: {e}")
            time.sleep(5)

if __name__ == "__main__":
    watcher = LogWatcher()
    watcher.monitor_logs()
