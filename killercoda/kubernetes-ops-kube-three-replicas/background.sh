#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

# Wait for the cluster to answer (up to 5 minutes), then for the nodes.
for _ in $(seq 1 150); do
  kubectl get nodes >/dev/null 2>&1 && break
  sleep 2
done
kubectl wait --for=condition=Ready nodes --all --timeout=180s >/dev/null 2>&1 || true

# The cluster is up (waited above). Nothing else to prepare.
:

touch "$LAB/.ready"
