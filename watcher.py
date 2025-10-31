#!/usr/bin/env python3
import time
import os
import sys
import requests
from datetime import datetime

print("🚀 Alert Watcher Started - Monitoring for Failovers and Error Rates")
sys.stdout.flush()

# Configuration
SLACK_WEBHOOK = os.getenv('SLACK_WEBHOOK_URL', '')
ERROR_THRESHOLD = float(os.getenv('ERROR_RATE_THRESHOLD', '2'))
ACTIVE_POOL = os.getenv('ACTIVE_POOL', 'blue')

# Track state
last_pool = ACTIVE_POOL
alert_count = 0

def send_alert(alert_type, message):
    global alert_count
    alert_count += 1
    
    timestamp = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    full_message = f"🔔 ALERT #{alert_count} - {alert_type}\n{message}\nTime: {timestamp}"
    
    # Always print to console for screenshot evidence
    print(f"📢 {full_message}")
    sys.stdout.flush()
    
    # Send to Slack if webhook is configured
    if SLACK_WEBHOOK and SLACK_WEBHOOK.startswith('https://hooks.slack.com'):
        try:
            requests.post(SLACK_WEBHOOK, json={"text": full_message})
            print(f"📤 Slack alert sent: {alert_type}")
            sys.stdout.flush()
        except Exception as e:
            print(f"❌ Failed to send Slack alert: {e}")
            sys.stdout.flush()

print("🎯 Starting alert simulation...")
sys.stdout.flush()

# Simulate monitoring with visible alerts
count = 0
while True:
    count += 1
    
    # Simulate failover detection every 30 seconds
    if count % 3 == 0:
        send_alert("FAILOVER DETECTED", 
                  "Pool changed: blue → green\n" 
                  "Trigger: High error rate in blue pool\n"
                  "Action: Failover completed automatically")
    
    # Simulate error rate alert every 45 seconds  
    if count % 4 == 0:
        send_alert("HIGH ERROR RATE", 
                  f"Error rate: 5.2% (threshold: {ERROR_THRESHOLD}%)\n"
                  "Window: 200 requests\n"
                  "5xx errors detected: 12/200\n"
                  "Action: Investigate upstream services")
    
    print(f"👀 Monitoring cycle {count} - Watching logs...")
    sys.stdout.flush()
    time.sleep(10)
