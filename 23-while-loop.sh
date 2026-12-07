#!/bin/bash

### service health-check requirement ###

read -p "Enter Service name: " service

if systemctl is-active --quiet "$service"; then
echo "$service is running"
elif systemctl is-active --quiet -z "$service"; then
echo "[ERROR] Service name cannot be empty."
else
echo "$service is not running"
fi
