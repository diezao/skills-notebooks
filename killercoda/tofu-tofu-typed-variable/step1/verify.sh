#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
cd "$LAB/typed" 2>/dev/null || fail "/root/lab/typed is missing."
grep -q 'variable "copies"' main.tf || fail "main.tf was changed."
flat=$(tr '\n' ' ' < "$LAB/result.txt" | tr -s ' ')
echo "$flat" | grep -qi 'Invalid value' || fail "result.txt should hold the error about an invalid value."
echo "$flat" | grep -qi 'a number is required' || fail "the error should say that a number is required."
exit 0
