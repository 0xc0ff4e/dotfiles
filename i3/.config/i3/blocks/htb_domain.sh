#!/bin/bash

if [[ -f $HOME/htb/.env ]];then
  cat $HOME/htb/.env |grep -i domain | cut -d "=" -f2
fi
