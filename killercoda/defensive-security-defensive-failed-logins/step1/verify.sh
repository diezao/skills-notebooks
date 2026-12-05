#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
expected=$(grep 'Failed password' "$LAB/auth.log" | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn | head -n 1 | awk '{print $1 " " $2}')
[ -n "$expected" ] || fail "the log file /root/lab/auth.log is missing or was changed."
got=$(awk 'NF{print $1 " " $2}' "$LAB/result.txt" | head -n 1)
[ "$got" = "$expected" ] || fail "result.txt should hold the failure count and the address that caused most failures."
exit 0
