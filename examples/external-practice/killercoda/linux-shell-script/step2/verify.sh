#!/bin/bash
LAB=${LAB:-/root/lab}
s="$LAB/count-errors.sh"
[ -f "$s" ] || { echo "Missing $s"; exit 1; }
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
rc=0; out=$(bash "$s" "$t/none.log" 2>"$t/err") || rc=$?
[ "$rc" = 2 ] || { echo "Missing file: expected exit 2, got $rc"; exit 1; }
[ -z "$out" ] && [ -s "$t/err" ] || { echo "Missing file: message must go to stderr only"; exit 1; }
rc=0; bash "$s" "$LAB/access.log" >/dev/null 2>&1 || rc=$?
[ "$rc" = 1 ] || { echo "14 errors: expected exit 1, got $rc"; exit 1; }
for i in 1 2 3; do printf '2026-02-01T00:00:0%dZ 10.0.0.1 GET /a 503 10\n' "$i"; done > "$t/small.log"
rc=0; out=$(bash "$s" "$t/small.log" 2>/dev/null) || rc=$?
[ "$rc" = 0 ] && [ "$(echo "$out" | tr -d '[:space:]')" = 3 ] || { echo "3 errors: expected output 3 and exit 0"; exit 1; }
