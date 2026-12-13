#!/bin/bash
NAME="IIOTPC"
TODAY=$(date +%Y-%m-%d)
USERS=$(who | wc -l)

echo "server: $NAME"
echo "Date: $TODAY"
echo "Users logged in: $USERS"
echo "Disk used: $(df -h / | tail -1 | awk '{print $5}')"
