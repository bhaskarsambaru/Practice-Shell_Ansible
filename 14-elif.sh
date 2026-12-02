#!/bin/bash

read -p "Enter your cpu util: " cpu

if [ "$cpu" -ge 90 ]; then

echo "CPU utilization is Critical"

elif [ "$cpu" -ge 70 ]; then

echo "CPU utilization is Warning"

else [ "$cpu" -le 70 ]; then

echo "CPU utilization is normal"

fi