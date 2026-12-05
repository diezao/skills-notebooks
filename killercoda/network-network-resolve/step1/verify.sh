#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
head -n 1 "$LAB/result.txt" | grep -qE '^([0-9]{1,3}\.){3}[0-9]{1,3}[[:space:]]+STREAM[[:space:]]+example\.com[[:space:]]*$' || fail "result.txt should hold one line: an IPv4 address, STREAM and example.com."
exit 0
