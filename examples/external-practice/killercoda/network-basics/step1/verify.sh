#!/bin/bash
LAB=${LAB:-/root/lab}
f="$LAB/answers/open-port.txt"
[ -f "$f" ] || { echo "Missing $f"; exit 1; }
want=$(ss -ltnH | awk '{print $4}' | grep -E '^(0\.0\.0\.0|\*|\[::\]):808[1-3]$' | sed 's/.*://' | head -1)
[ -n "$want" ] || { echo "The servers are not running; restart the scenario."; exit 1; }
[ "$(tr -d '[:space:]' < "$f")" = "$want" ] || { echo "That port is not open on all interfaces."; exit 1; }
