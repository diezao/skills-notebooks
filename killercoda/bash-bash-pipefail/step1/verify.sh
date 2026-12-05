#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
[ "$(cat "$LAB/result.txt")" = "$(printf 'plain:0\npipefail:1')" ] || fail "result.txt should hold exactly two lines: the plain run first, then the pipefail run."
exit 0
