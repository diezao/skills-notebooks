#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
command -v docker >/dev/null || fail "docker is not available."
head -n 1 "$LAB/img/Dockerfile" 2>/dev/null | grep -qE '^FROM[[:space:]]+alpine:3\.20[[:space:]]*$' || fail "the first line of /root/lab/img/Dockerfile should start from alpine:3.20."
docker image inspect lab:1 >/dev/null 2>&1 || fail "the image lab:1 does not exist. Build it with that tag."
out=$(docker run --rm lab:1 2>/dev/null) || fail "could not run lab:1."
[ "$out" = built-in-lab ] || fail "the container does not print the message from msg.txt."
[ "$(cat "$LAB/result.txt")" = "$out" ] || fail "result.txt does not match what the container prints."
exit 0
