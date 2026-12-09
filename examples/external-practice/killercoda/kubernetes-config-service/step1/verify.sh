#!/bin/bash
v=$(kubectl -n lab get configmap web-config -o jsonpath='{.data.message}' 2>/dev/null)
[ -n "$v" ] || { echo "ConfigMap web-config with a non-empty key 'message' not found in namespace lab"; exit 1; }
