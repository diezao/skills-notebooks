#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
line=$(grep -E '^[[:space:]]*[0-9]+[[:space:]]+S[^[:space:]]*[[:space:]]+sleep 300[[:space:]]*$' "$LAB/result.txt" | head -n 1)
[ -n "$line" ] || fail "result.txt should hold a ps line: process ID, a state that starts with S, and the command sleep 300."
pid=$(echo "$line" | awk '{print $1}')
state=$(ps -o stat= -p "$pid" 2>/dev/null | tr -d ' ')
case "$state" in ""|Z*) ;; *) fail "process $pid is still running. Stop it with a plain kill." ;; esac
pgrep -x -f 'sleep 300' >/dev/null 2>&1 && fail "a 'sleep 300' process is still running."
exit 0
