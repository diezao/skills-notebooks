#!/bin/bash
LAB=${LAB:-/root/lab}
alive() { local p; for p in $(pgrep -x "$1"); do [ "$(ps -o stat= -p "$p" | cut -c1)" != Z ] && return 0; done; return 1; }
! alive lab-spinner || { echo "The runaway is still running."; exit 1; }
for n in lab-worker-a lab-worker-b lab-keeper; do
  alive "$n" || { echo "$n was stopped; restart the scenario."; exit 1; }
done
