#!/bin/bash

read -p "Enter first number: " a
read -p "Enter secound number: " b


sum=$((a+b))
sub=$((a-b))
multi=$((a*b))
division=$((a/b))
reminder=$((a%b))

echo "Addition is $sum"
echo "substarcation is $sub"
echo "multiplication is $multi"
echo "division is $division"
echo "reminder is $reminder"