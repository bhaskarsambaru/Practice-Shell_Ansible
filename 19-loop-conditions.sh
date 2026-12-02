#!/bin/bash

for service in sshd nginix git mysql
do
  if systemctl status $service; then
   echo "The $service is running"
  else
   echo "The $service is not running"
  fi
done  


   