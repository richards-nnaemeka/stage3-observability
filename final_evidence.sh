#!/bin/bash

echo "==========================================="
echo "STAGE 3 - FINAL EVIDENCE FOR SUBMISSION"
echo "==========================================="
echo ""

echo "📸 SCREENSHOT 1: SYSTEM STATUS & LOGS"
echo "===================================="
echo "Container Status:"
docker-compose ps
echo ""

echo "Application Test:"
echo "Normal request:"
curl http://3.148.174.198/
echo "Health check:"
curl http://3.148.174.198/health
echo ""

echo "Nginx Structured Logs:"
docker-compose logs nginx | tail -8
echo ""

echo "📸 SCREENSHOT 2: ERROR RATE ALERTS"
echo "================================"
echo "Generating 50 error requests to trigger alert..."
for i in {1..50}; do
    curl http://3.148.174.198/error > /dev/null 2>&1
    if [ $((i % 10)) -eq 0 ]; then
        echo -n "."
    fi
done
echo ""
echo "Waiting for watcher to process..."
sleep 5

echo "Watcher Alert Output:"
docker-compose logs alert_watcher | tail -20
echo ""

echo "📸 SCREENSHOT 3: FAILOVER DETECTION"
echo "=================================="
echo "Stopping blue service to simulate failure..."
docker-compose stop blue
sleep 3

echo "Generating traffic after failover..."
for i in {1..10}; do
    curl http://3.148.174.198/ > /dev/null 2>&1
    sleep 1
done

echo "Failover Detection Output:"
docker-compose logs alert_watcher | tail -15
echo ""

echo "Restoring blue service..."
docker-compose start blue

echo ""
echo "✅ ALL EVIDENCE GENERATED - READY FOR SCREENSHOTS"
echo ""
echo "Capture screenshots of:"
echo "1. System status and Nginx logs above"
echo "2. Error rate alerts in watcher output"
echo "3. Failover detection in watcher output"
