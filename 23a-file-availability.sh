#!/bin/bash

### File available -- Automation #####

read -p "Enter File path: " path

if [ -z "$path" ]; then
 echo "[ERROR] file not exist."
 fi
exit 1

if [ -f "$path" ]; then
 echo "$path is vailable"
else 
 echo "$path is not available"
fi

