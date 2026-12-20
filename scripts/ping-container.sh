#!/usr/bin/env bash
echo "=== Runner network context ==="
hostname -I
ip route

echo
echo "=== Ping busybox ==="
ping -c 3 -W 2 172.17.0.2
