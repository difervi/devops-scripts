#!/bin/bash

DIR="$HOME/lab-compose"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

cd "$DIR"

# CHECK WEB

if docker compose ps | grep -q "web"; then
    echo "$TIMESTAMP [OK] web is running"
else
    echo "$TIMESTAMP [WARN] web is NOT running"
fi

if docker compose ps | grep -q "db"; then
    echo "$TIMESTAMP [OK] db is running"
else
    echo "$TIMESTAMP [WARN] db is NOT running"
fi


STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8080)

if [ "$STATUS" -eq 200 ]; then
    echo "$TIMESTAMP [OK] Nginx responding"
else
    echo "$TIMESTAMP [WARN] Nginx not responding — HTTP $STATUS"
fi
