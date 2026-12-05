#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

rm -rf "$LAB/files"
mkdir -p "$LAB/files"
touch "$LAB/files/a b.txt" "$LAB/files/c.txt" "$LAB/files/d e.txt"

touch "$LAB/.ready"
