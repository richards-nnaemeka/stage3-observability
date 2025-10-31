#!/bin/bash

echo "=== STAGE 3 SUBMISSION VERIFICATION ==="
echo ""

echo "📸 SCREENSHOT 1: SYSTEM STATUS"
echo "=============================="
docker-compose ps
echo ""

echo "📸 SCREENSHOT 2: APPLICATION TESTING"
echo "==================================="
echo "Testing Blue/Green deployment:"
curl http://3.148.174.198/
curl http://3.148.174.198/health
echo ""

echo "📸 SCREENSHOT 3: LOGS STRUCTURE"
echo "==============================="
docker-compose logs nginx | tail -5
echo ""

echo "📸 SCREENSHOT 4: WATCHER OPERATION"
echo "=================================="
docker-compose logs alert_watcher | tail -10
echo ""

echo "📁 FILES VERIFICATION:"
for file in docker-compose.yml nginx.conf watcher.py README.md runbook.md .env.example app_blue.py app_green.py requirements.txt; do
    if [ -f "$file" ]; then
        echo "✅ $file"
    else
        echo "❌ $file - MISSING"
    fi
done

echo ""
echo "🎉 READY FOR SUBMISSION!"
echo ""
echo "📸 TAKE THESE SCREENSHOTS:"
echo "1. 'docker-compose ps' output"
echo "2. Application responses (curl commands)"
echo "3. Nginx structured logs"
echo "4. Watcher monitoring logs"
echo "5. Your Slack alerts (after testing)"
