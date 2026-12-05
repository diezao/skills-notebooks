#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
command -v kubectl >/dev/null || fail "kubectl is not available."
get() { kubectl get deployment web -o jsonpath="$1" 2>/dev/null; }
[ "$(get '{.spec.template.spec.containers[0].image}')" = nginx:1.27-alpine ] || fail "Deployment web with image nginx:1.27-alpine was not found."
[ "$(get '{.spec.replicas}')" = 3 ] || fail "the Deployment should have three replicas."
[ "$(get '{.status.readyReplicas}')" = 3 ] || fail "not all three Pods are ready yet."
expected=$(kubectl get pods -l app=web -o name | sort)
[ "$(printf '%s\n' "$expected" | wc -l)" = 3 ] || fail "expected exactly three Pods with the label app=web."
[ "$(sort "$LAB/result.txt")" = "$expected" ] || fail "result.txt should hold the names of the three current Pods, as pod/<name>."
exit 0
