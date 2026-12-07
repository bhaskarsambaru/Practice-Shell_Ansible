#!/bin/bash

### File available -- Automation #####

read -p "Enter File path: " path

if [ -f "$path" ]; then
 echo "$path is vailable"
else 
 echo "$path is not available"
fi

if [ -z "$path" ]; then
 echo "[ERROR] file not exist."
 fi