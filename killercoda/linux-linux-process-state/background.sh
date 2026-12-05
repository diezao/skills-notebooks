#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

# Nothing to prepare except the lab folder: the learner starts the process.
pkill -x -f 'sleep 300' >/dev/null 2>&1 || true

touch "$LAB/.ready"
