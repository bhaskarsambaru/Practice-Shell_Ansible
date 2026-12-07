#!/bin/bash

### service health-check requirement ###

read -p "Enter Service name: " service
max_attempts=5
retry_intervals=5
attempt=1

if [ -z "$service" ]; then
 echo "[ERROR] Service name cannot be empty."
 exit 1
elif systemctl is-active --quiet "$service"; then
 echo "$service is running"
else
 echo "$service is not running"
fi
while [ "$attempt" -le "$max_attempts" ]; do
if
 systemctl is-active --quiet "$service"
 sleep "$retry_intervals"
 attempt=$((attempt + 1))
 echo "Attempt "$attempt"/"$max_attemps": Checking $service"
else 
 echo "$service is not running"
fi
done