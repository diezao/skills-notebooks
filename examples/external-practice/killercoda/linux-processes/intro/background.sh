#!/bin/bash
LAB=${LAB:-/root/lab}
set -eu
mkdir -p "$LAB/answers" /opt/skills-lab/bin
B=/opt/skills-lab/bin
for n in lab-worker-a lab-worker-b lab-keeper; do cp "$(command -v sleep)" "$B/$n"; done
cp "$(command -v yes)" "$B/lab-spinner"
for n in lab-worker-a lab-worker-b lab-keeper; do setsid nohup "$B/$n" 3000 >/dev/null 2>&1 & done
setsid nohup "$B/lab-spinner" >/dev/null 2>&1 &
sleep 1
touch /tmp/skills-lab-ready
