#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
command -v docker >/dev/null || fail "docker is not available."
docker network inspect labnet >/dev/null 2>&1 || fail "the network labnet does not exist."
[ "$(docker inspect -f '{{.State.Running}}' web 2>/dev/null)" = true ] || fail "the container web is not running."
docker inspect -f '{{json .NetworkSettings.Networks}}' web 2>/dev/null | grep -q '"labnet"' || fail "web is not on the network labnet."
[ "$(docker inspect -f '{{.Config.Image}}' web)" = nginx:1.27-alpine ] || fail "web should use the image nginx:1.27-alpine."
[ "$(cat "$LAB/result.txt")" = 200 ] || fail "result.txt should hold the status code 200."
exit 0
