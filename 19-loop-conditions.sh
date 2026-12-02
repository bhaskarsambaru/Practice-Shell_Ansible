#!/bin/bash

for service i sshd nginix git mysql
do
  if systemctl status $service; $?; then
   echo "The $service is running"
else
   echo "The $service is not running"
fi


   