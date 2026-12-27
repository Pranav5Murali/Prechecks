#!/bin/bash

echo "=== Ping the container from Nginx ==="
ping -c 2 -W 1 apache-container

status=$?

if [ "$status" -eq 0 ]; then
    echo "Ping successful"
else
    echo "Ping not successful"
fi

echo
echo "=== Checking HTTP connectivity ==="

response=$(curl -sf http://apache-container:80)
status=$?

if [ "$status" -eq 0 ] && [ -n "$response" ]; then
    echo "Curl successful"
else
    echo "Curl unsuccessful"
fi
