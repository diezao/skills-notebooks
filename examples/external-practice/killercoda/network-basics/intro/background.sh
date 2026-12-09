#!/bin/bash
LAB=${LAB:-/root/lab}
set -eu
mkdir -p "$LAB/www" "$LAB/answers"
printf 'synthetic-hello-4821\n' > "$LAB/www/hello.txt"
printf '10.99.0.77/26\n' > "$LAB/subnet-task.txt"
cd "$LAB/www" || exit 1
setsid nohup python3 -m http.server 8081 --bind 127.0.0.1 >/dev/null 2>&1 &
setsid nohup python3 -m http.server 8082 --bind 0.0.0.0   >/dev/null 2>&1 &
setsid nohup python3 -m http.server 8083 --bind 127.0.0.1 >/dev/null 2>&1 &
for _ in $(seq 1 20); do ss -ltn | grep -q ':8083 ' && break; sleep 0.5; done
touch /tmp/skills-lab-ready
