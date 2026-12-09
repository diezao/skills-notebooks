#!/bin/bash
LAB=${LAB:-/root/lab}
for _ in $(seq 1 30); do
  n=$(sacct -n -X -P -S today --name=lab-mixed --format=State 2>/dev/null | grep -cvE 'PENDING|RUNNING')
  [ "$n" -ge 4 ] && break; sleep 3
done
want=$(sacct -n -X -P -S today --name=lab-mixed --format=JobID,State 2>/dev/null | awk -F'|' '$2 ~ /FAILED/ {split($1,a,"_"); print a[2], "FAILED"}' | tail -1)
[ -n "$want" ] || { echo "No failed lab-mixed task found in sacct yet"; exit 1; }
[ "$(tr -s '[:space:]' ' ' < "$LAB/answers/failed.txt" 2>/dev/null | sed 's/ *$//')" = "$want" ] || { echo "Expected task number and state from sacct"; exit 1; }
