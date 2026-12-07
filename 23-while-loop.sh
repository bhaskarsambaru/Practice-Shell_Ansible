#!/bin/bash

### service health-check requirement ###

read -p "Enter Service name: " service

if systemctl is-active --quiet "$service"; then

echo "$service is running"

else

echo "$service is not running"

fi
