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
rm -rf "$LAB/m"
mkdir -p "$LAB/m"
(
  cd "$LAB/m" || exit 1
  git init -q -b main
  echo base > notes.txt
  git add notes.txt
  git commit -q -m base
  git switch -q -c side
  echo side > notes.txt
  git commit -q -am side
  git switch -q main
  echo main > notes.txt
  git commit -q -am main
)

touch "$LAB/.ready"
