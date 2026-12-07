#!/bin/bash

### File available -- Automation #####

read -p "Enter File path: " path

while '[ -f "$path"]'; do

if File $path is available; then
 echo "$path is vailable"
else 
 echo "$path is not available"
fi
done