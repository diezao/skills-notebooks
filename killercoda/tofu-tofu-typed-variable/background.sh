#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

rm -rf "$LAB/typed"
mkdir -p "$LAB/typed"
printf 'variable "copies" {\n  type = number\n}\noutput "doubled" {\n  value = var.copies * 2\n}\n' > "$LAB/typed/main.tf"

touch "$LAB/.ready"
