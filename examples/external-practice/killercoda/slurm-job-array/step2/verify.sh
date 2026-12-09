#!/bin/bash
LAB=${LAB:-/root/lab}
for _ in $(seq 1 40); do
  n=$(sacct -n -X -P -S today --name=lab-slow --format=State 2>/dev/null | grep -c COMPLETED)
  [ "$n" -ge 4 ] && break; sleep 3
done
[ "${n:-0}" -ge 4 ] || { echo "Four completed lab-slow tasks not found yet (try again in a moment)"; exit 1; }
sacct -n -X -P -S today --name=lab-slow --format=Start,End,State | grep COMPLETED | python3 -c '
import sys, datetime as d
iv = []
for l in sys.stdin:
    s, e, _ = l.strip().split("|")
    iv.append((d.datetime.fromisoformat(s), d.datetime.fromisoformat(e)))
iv = iv[-4:]
peak = max(sum(1 for (s2, e2) in iv if s2 <= s < e2) for (s, _) in iv)
sys.exit(0 if peak <= 2 else 1)' || { echo "More than 2 tasks ran at the same time"; exit 1; }
