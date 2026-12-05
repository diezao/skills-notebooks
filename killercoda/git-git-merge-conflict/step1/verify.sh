#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
cd "$LAB/m" 2>/dev/null || fail "/root/lab/m is missing."
[ -f .git/MERGE_HEAD ] || fail "no merge is in progress. Merge the branch side into main."
[ "$(git status --short)" = "UU notes.txt" ] || fail "the conflict is already changed or resolved. Restart the scenario to start again."
[ "$(cat "$LAB/result.txt")" = "UU notes.txt" ] || fail "result.txt should hold the status line for notes.txt."
exit 0
