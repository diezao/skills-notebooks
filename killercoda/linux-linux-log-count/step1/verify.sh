#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
expected=$(grep -c ERROR "$LAB/app.log" 2>/dev/null)
[ "$expected" = 3 ] || fail "the log file /root/lab/app.log is missing or was changed."
[ "$(tr -d '[:space:]' < "$LAB/result.txt")" = "$expected" ] || fail "result.txt should hold only the number of lines that contain ERROR."
exit 0
