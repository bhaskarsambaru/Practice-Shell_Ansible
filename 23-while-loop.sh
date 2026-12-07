#!/bin/bash

### service health-check requirement ###

read -p: "Enter Service name " service

if $service [ check service status]; then

systemctl status $service

echo "$service is running"

else

echo "$service is not running"

fi
