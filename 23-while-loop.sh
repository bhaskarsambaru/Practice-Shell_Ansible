#!/bin/bash

### service health-check requirement ###

read -p "Enter Service name: " service

if [ -z "$service" ]; then
 echo "[ERROR] Service name cannot be empty."
 exit 1
else systemctl is-active --quiet "$service"; then
 echo "$service is running"
elif
 echo "$service is not running"
fi
