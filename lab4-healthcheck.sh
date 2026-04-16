#!/usr/bin/env bash

HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://127.0.0.1:8000/)

if [ "$HTTP_CODE" -eq 200 ]; then
    echo "OK: Service is running (HTTP 200)"
    exit 0
else
    echo "FAIL: Service is down or returning HTTP $HTTP_CODE"
    exit 1
fi
