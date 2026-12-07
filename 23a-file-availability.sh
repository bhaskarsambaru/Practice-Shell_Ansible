#!/bin/bash

### File available -- Automation #####

read -p "Enter File path: " path
max_attempts=3
retray=2
attempts=3

while '[ -f "$path"]'; do

if ls -l $path is available; then
 echo "$path is vailable"
else 
 echo "$path is not available"
fi
done