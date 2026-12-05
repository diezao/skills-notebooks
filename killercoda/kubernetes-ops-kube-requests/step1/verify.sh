#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
command -v kubectl >/dev/null || fail "kubectl is not available."
get() { kubectl get deployment web -o jsonpath="$1" 2>/dev/null; }
[ "$(get '{.spec.template.spec.containers[0].resources.requests.cpu}')" = 100m ] || fail "the CPU request of web is not 100m yet."
[ "$(get '{.spec.template.spec.containers[0].resources.requests.memory}')" = 64Mi ] || fail "the memory request of web is not 64Mi yet."
[ -z "$(get '{.spec.template.spec.containers[0].resources.limits}')" ] || fail "do not set limits in this lab."
[ "$(cat "$LAB/result.txt")" = "$(get '{.spec.template.spec.containers[0].resources.requests}')" ] || fail "result.txt should hold the requests object printed by kubectl."
exit 0
