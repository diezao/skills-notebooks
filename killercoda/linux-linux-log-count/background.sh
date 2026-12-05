#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

printf 'INFO start\nERROR disk full\nINFO retry\nERROR timeout\nINFO ok\nERROR disk full\n' > "$LAB/app.log"

touch "$LAB/.ready"
