#!/usr/bin/env bash

echo "=== Runner network context ==="
a1=$(whoami)
a2=$(uname -a)
echo "User: $a1"
echo "Kernel: $a2"

echo
echo "=== Ping busybox ==="
ping -c 3 -W 2 busybox-container

