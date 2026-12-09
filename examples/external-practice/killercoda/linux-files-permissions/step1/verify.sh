#!/bin/bash
LAB=${LAB:-/root/lab}
f="$LAB/answers/world-writable.txt"
[ -f "$f" ] || { echo "Missing $f"; exit 1; }
got=$(sed 's#^\./##' "$f" | sed '/^$/d' | sort)
want=$(sort "$LAB/.state/world-writable.txt")
[ "$got" = "$want" ] || { echo "The list does not match the world-writable files."; exit 1; }
