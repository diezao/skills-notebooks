#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
command -v docker >/dev/null || fail "docker is not available."
docker image inspect alpine:3.20 >/dev/null 2>&1 || fail "the image alpine:3.20 is not on this machine yet."
expected=$(docker run --rm alpine:3.20 cat /etc/alpine-release 2>/dev/null) || fail "could not run alpine:3.20."
[ "$(cat "$LAB/result.txt")" = "$expected" ] || fail "result.txt does not match what the container prints."
case "$expected" in 3.20.*) ;; *) fail "unexpected version: $expected" ;; esac
exit 0
