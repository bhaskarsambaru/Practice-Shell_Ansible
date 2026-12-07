#!/bin/bash

### File available -- Automation #####

read -p "Enter file path: " path

if [ -z "$path" ]; then

 echo "File path is not available."
 exit 1
fi
max_attempts=3
retry_intervals=4
attempts=1

while [ "$attempts" -le "$max_attempts" ]; do

echo "attempt $attempts/$max_attempts"

if [ -f "$path" ]; then
 echo "$path is available"
 exit 0
else
 echo "$path is not available"
fi
done
if [ "$attempts" -lt "$max_attempts" ]; then
    sleep "$retry_intervals"
fi

attempts=$((attempts + 1))

done


