#!/bin/bash
LAB=${LAB:-/root/lab}
f="$LAB/answers/spinner.pid"
[ -f "$f" ] || { echo "Missing $f"; exit 1; }
want=$(pgrep -x lab-spinner | head -1)
[ -n "$want" ] || { echo "lab-spinner is no longer running; restart the scenario."; exit 1; }
[ "$(tr -d '[:space:]' < "$f")" = "$want" ] || { echo "That is not the process using the most CPU."; exit 1; }
