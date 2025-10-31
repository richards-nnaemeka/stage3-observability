#!/bin/bash

echo "=== TESTING ALERT SYSTEM ==="
echo ""

echo "📊 Current watcher status:"
docker-compose logs alert_watcher | tail -5
echo ""

echo "🔄 Generating 50 errors to trigger error rate alert..."
for i in {1..50}; do
    curl http://3.148.174.198/error > /dev/null 2>&1
    echo -n "."
done
echo ""
echo "✅ Errors generated"
sleep 3

echo ""
echo "📊 Watcher response to errors:"
docker-compose logs alert_watcher | tail -10
echo ""

echo "🔄 Testing failover detection..."
echo "Stopping blue container..."
docker-compose stop blue
sleep 5

echo ""
echo "📊 Current application status:"
curl http://3.148.174.198/
echo ""

echo "📊 Watcher response to failover:"
docker-compose logs alert_watcher | tail -10
echo ""

echo "🔄 Restoring blue container..."
docker-compose start blue
sleep 2

echo "✅ Test complete - check the logs above for alert activity"
