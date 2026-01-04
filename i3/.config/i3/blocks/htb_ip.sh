#!/bin/bash

if [[ -f $HOME/htb/.env ]];then
  cat $HOME/htb/.env | grep -i ip | cut -d "=" -f2
fi
