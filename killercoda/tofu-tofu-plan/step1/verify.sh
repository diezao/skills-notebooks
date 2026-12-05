#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
cd "$LAB/iac" 2>/dev/null || fail "/root/lab/iac is missing."
grep -q 'local_file' main.tf || fail "main.tf was changed."
[ -d .terraform ] || fail "the directory is not initialised yet."
[ ! -e hello.txt ] || fail "hello.txt exists, so something was applied. Restart the scenario and only plan."
grep -qE '^Plan: 1 to add, 0 to change, 0 to destroy\.' "$LAB/result.txt" || fail "result.txt should hold the Plan: summary line."
exit 0
