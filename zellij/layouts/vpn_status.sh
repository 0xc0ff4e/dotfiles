#!/bin/bash

if [ $(ip a | grep "tun0" | wc -l ) -gt 0 ]; then
   hostname -I | awk '{print $2}'
else
   echo "disconnected"
fi
