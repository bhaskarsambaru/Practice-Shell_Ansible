#!/bin/bash

### Service health-check requirement ###

read -p "Enter Service name: " service

max_attempts=5
retry_intervals=5
attempt=1

if [ -z "$service" ]; then
    echo "[ERROR] Service name cannot be empty."
    exit 1
fi

while [ "$attempt" -le "$max_attempts" ]; do

    echo "Attempt $attempt/$max_attempts: Checking $service"

    if systemctl is-active --quiet -- "$service"; then
        echo "[SUCCESS] $service is running"
        exit 0
    else
        echo "[WARNING] $service is not running"
    fi

    if [ "$attempt" -lt "$max_attempts" ]; then
        sleep "$retry_intervals"
    fi

    attempt=$((attempt + 1))

done

echo "[ERROR] Service health check failed."
exit 1