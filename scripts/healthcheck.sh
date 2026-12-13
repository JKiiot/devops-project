#!/bin/bash
# Check if the website is up

URL="http://localhost"
STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$STATUS" = "200" ]; then
    echo "$(date '+%F %T') OK   $URL returned $STATUS"
    exit 0
else
    echo "$(date '+%F %T') FAIL $URL returned $STATUS"
    exit 1
fi
