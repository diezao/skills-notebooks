#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

rm -rf "$LAB/conf"
mkdir -p "$LAB/conf"
echo "port=8080" > "$LAB/conf/app.conf"
chmod 644 "$LAB/conf/app.conf"

touch "$LAB/.ready"
