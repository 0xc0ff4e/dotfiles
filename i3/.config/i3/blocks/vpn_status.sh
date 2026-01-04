#!/bin/bash

if [ $(ip a | grep "tun0" | wc -l ) -gt 0 ]; then
   ip a | grep tun0 | grep inet | awk '{print $2}' | cut -d "/" -f1
fi