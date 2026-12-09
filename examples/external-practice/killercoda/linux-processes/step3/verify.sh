#!/bin/bash
LAB=${LAB:-/root/lab}
pid=$(pgrep -x lab-worker-a | head -1)
[ -n "$pid" ] || { echo "lab-worker-a is not running."; exit 1; }
st=$(ps -o stat= -p "$pid" | cut -c1)
[ "$st" = T ] || { echo "lab-worker-a is not stopped (state $st)."; exit 1; }
[ "$(tr -d '[:space:]' < "$LAB/answers/state.txt" 2>/dev/null)" = T ] || { echo "Write the state letter to answers/state.txt."; exit 1; }
