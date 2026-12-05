#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
f="$LAB/conf/app.conf"
[ -f "$f" ] || fail "app.conf is missing."
[ "$(cat "$f")" = "port=8080" ] || fail "the content of app.conf was changed."
[ "$(stat -c %a "$f")" = 640 ] || fail "the mode of app.conf is not right yet."
[ "$(cat "$LAB/result.txt")" = "$(cd "$LAB/conf" && stat -c '%a %U %n' app.conf)" ] || fail "result.txt should hold the line printed for app.conf: mode, owner, name."
exit 0
