#!/bin/bash
LAB=${LAB:-/root/lab}
for _ in $(seq 1 30); do
  ok=1; for i in 1 2 3 4 5 6; do [ -f "$LAB/out/task_$i.txt" ] || ok=0; done
  [ $ok = 1 ] && break; sleep 2
done
for i in 1 2 3 4 5 6; do
  [ "$(tr -d '[:space:]' < "$LAB/out/task_$i.txt" 2>/dev/null)" = $((i*i)) ] || { echo "task_$i.txt is missing or wrong"; exit 1; }
done
