#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
cd "$LAB/iac" 2>/dev/null || fail "/root/lab/iac is missing."
[ "$(cat hello.txt 2>/dev/null)" = hello ] || fail "hello.txt does not exist yet. Apply the configuration."
grep -q 'local_file' terraform.tfstate 2>/dev/null || fail "no state was written."
grep -qE '^local_file\.greeting[[:space:]]*$' "$LAB/result.txt" || fail "result.txt should list local_file.greeting."
grep -q 'No changes\.' "$LAB/result.txt" || fail "result.txt should end with the 'No changes.' line of the second plan."
exit 0
