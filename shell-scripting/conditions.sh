#!/bin/bash

read -p "enter servers is up/down: " status

if [ "$status" = "up" ];then
echo "Server is up"

elif [ "$status" = "down" ];then
echo "Server is down"

else
echo "Server is not reachable"  
fi