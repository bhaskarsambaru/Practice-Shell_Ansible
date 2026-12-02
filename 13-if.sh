#!/bin/bash

read -p "Enter your age:" age

if [ "$age" -ge 18 ]; then

echo "you are eligible for vote"

else

echo " You are not eligible for vote"

fi