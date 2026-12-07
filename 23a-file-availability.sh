#!/bin/bash

### File available -- Automation #####

read -p "Enter file path: " path

if [ -z "$path" ]; then

 echo "File path is not available."
 exit 1
fi
max_attempts=3
retry_intervals=3
attempts=1

while [ $attempts/$max_attempts ]; do

if $path is available; then
 echo "$path is available"
else
 echo "$path is not available"
fi

done



