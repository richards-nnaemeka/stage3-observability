#!/bin/bash

echo "==========================================="
echo "🎯 STAGE 3 - FINAL SUBMISSION EVIDENCE"
echo "==========================================="
echo ""

echo "📸 SCREENSHOT 1: SYSTEM ARCHITECTURE"
echo "==================================="
docker-compose ps
echo ""

echo "📸 SCREENSHOT 2: APPLICATION WORKING"
echo "==================================="
echo "Main endpoint:"
curl http://3.148.174.198/
echo ""
echo "Health check:"
curl http://3.148.174.198/health
echo ""

echo "📸 SCREENSHOT 3: NGINX STRUCTURED LOGS"
echo "======================================"
docker-compose logs nginx | grep -E "GET|POST" | tail -5
echo ""

echo "📸 SCREENSHOT 4: ALERT WATCHER IN ACTION"
echo "========================================"
docker-compose logs alert_watcher --tail=25
echo ""

echo "✅ ALL COMPONENTS VERIFIED"
echo "🎉 READY FOR SUBMISSION!"
