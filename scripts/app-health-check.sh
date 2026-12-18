#!/bin/bash
# Problem Statement 2 - Task 4: Application Health Checker
# Usage: bash scripts/app-health-check.sh [url] [expected_status] [retries]
set -u
URL=${1:-http://localhost:4499/}
EXPECTED=${2:-200}
RETRIES=${3:-3}

for i in $(seq 1 "$RETRIES"); do
  code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$URL" || echo 000)
  if [ "$code" = "$EXPECTED" ]; then
    echo "UP: $URL returned HTTP $code (attempt $i)"
    exit 0
  fi
  echo "Attempt $i: $URL returned HTTP $code, expected $EXPECTED"
  sleep 2
done
echo "DOWN: $URL did not return HTTP $EXPECTED after $RETRIES attempts - ALERT"
exit 1
