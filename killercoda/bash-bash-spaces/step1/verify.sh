#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
[ "$(ls "$LAB/files" | wc -l)" = 3 ] || fail "the three files in /root/lab/files must stay as they are."
[ "$(cat "$LAB/result.txt")" = "safe=3 unsafe=5" ] || fail "result.txt has the wrong counts. Count loop iterations, not files."
exit 0
