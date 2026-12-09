#!/bin/bash
LAB=${LAB:-/root/lab}
f="$LAB/answers/top-paths.txt"
[ -f "$f" ] || { echo "Missing $f"; exit 1; }
want=$(awk '$5 ~ /^5[0-9][0-9]$/ {c[$4]++} END{for(p in c) print p, c[p]}' "$LAB/access.log" | sort -k2,2nr -k1,1 | head -3)
got=$(sed '/^[[:space:]]*$/d' "$f" | awk '{print $1, $2}')
[ "$got" = "$want" ] || { echo "Expected:"; echo "$want"; exit 1; }
