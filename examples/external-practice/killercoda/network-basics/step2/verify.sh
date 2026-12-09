#!/bin/bash
LAB=${LAB:-/root/lab}
getent hosts lab.test | grep -q '^127\.0\.0\.1' || { echo "lab.test does not resolve to 127.0.0.1"; exit 1; }
cmp -s "$LAB/answers/hello.txt" "$LAB/www/hello.txt" || { echo "answers/hello.txt does not match the served file"; exit 1; }
