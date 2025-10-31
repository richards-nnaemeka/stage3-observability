#!/bin/bash

echo "========================================"
echo "STAGE 3 - EVIDENCE FOR SUBMISSION"
echo "========================================"
echo ""

echo "📸 SCREENSHOT 1: SYSTEM STATUS"
echo "=============================="
docker-compose ps

echo ""
echo "Testing application:"
echo "Normal request:"
curl http://3.148.174.198/
echo "Health check:"
curl http://3.148.174.198/health

echo ""
echo "Nginx logs (last 8 lines):"
docker-compose logs nginx | tail -8

echo ""
echo "📸 SCREENSHOT 2: ERROR RATE TEST"
echo "==============================="
echo "Generating 30 error requests..."
for i in {1..30}; do
    curl http://3.148.174.198/error > /dev/null 2>&1
    echo -n "."
done
echo ""
echo "Waiting for processing..."
sleep 5

echo "Watcher logs:"
docker-compose logs alert_watcher | tail -15

echo ""
echo "📸 SCREENSHOT 3: FAILOVER TEST"
echo "============================="
echo "Stopping blue service..."
docker-compose stop blue
sleep 3

echo "Generating traffic..."
for i in {1..5}; do
    curl http://3.148.174.198/ > /dev/null 2>&1
    sleep 1
done

echo "Watcher logs (failover):"
docker-compose logs alert_watcher | tail -10

echo ""
echo "Restoring blue service..."
docker-compose start blue

echo ""
echo "✅ EVIDENCE READY FOR CAPTURE"
