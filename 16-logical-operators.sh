#!/bin/bash

read -p "Enter your age: " age

if [ "$age" -lt 0 ] || [ "$age" -gt 120 ]; then
    echo "Invalid age details"
elif [ "$age" -ge 18 ] && [ "$age" -le 120 ]; then
    echo "You are eligible for vote"
else
    echo "You are not eligible for vote"
fi