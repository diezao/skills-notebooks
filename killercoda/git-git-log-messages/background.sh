#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

git config --global --get user.name >/dev/null 2>&1 || git config --global user.name Learner
git config --global --get user.email >/dev/null 2>&1 || git config --global user.email learner@example.invalid
rm -rf "$LAB/g"
mkdir -p "$LAB/g"
echo one > "$LAB/g/report.txt"

touch "$LAB/.ready"
