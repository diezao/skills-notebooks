#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
command -v kubectl >/dev/null || fail "kubectl is not available."
get() { kubectl get deployment web -o jsonpath="$1" 2>/dev/null; }
[ "$(get '{.spec.template.spec.containers[0].image}')" = nginx:1.27-alpine ] || fail "web does not use nginx:1.27-alpine now."
rev=$(get '{.metadata.annotations.deployment\.kubernetes\.io/revision}')
[ "${rev:-0}" -ge 3 ] 2>/dev/null || fail "no rollout and rollback were recorded for web."
kubectl get rs -l app=web -o jsonpath='{.items[*].spec.template.spec.containers[0].image}' 2>/dev/null | grep -q 'nginx:1.26-alpine' || fail "the image nginx:1.26-alpine was never rolled out."
[ "$(get '{.status.readyReplicas}')" = "$(get '{.spec.replicas}')" ] || fail "the rollout is not complete yet."
[ "$(cat "$LAB/result.txt")" = nginx:1.27-alpine ] || fail "result.txt should hold the image of the first version."
exit 0
