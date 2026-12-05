#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

for _ in $(seq 1 30); do
  docker info >/dev/null 2>&1 && break
  sleep 2
done
# Start from a clean slate if this script runs again.
docker rm -f web >/dev/null 2>&1 || true
docker network rm labnet >/dev/null 2>&1 || true

touch "$LAB/.ready"
