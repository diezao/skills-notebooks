#!/bin/bash
n=$(kubectl -n lab get endpoints web -o jsonpath='{.subsets[*].addresses[*].ip}' 2>/dev/null | wc -w)
[ "$n" = 2 ] || { echo "Service web has $n endpoints, expected 2"; exit 1; }
want=$(kubectl -n lab get configmap web-config -o jsonpath='{.data.message}')
out=$(kubectl -n lab run svc-verify --rm -i --restart=Never --image=busybox:1.36 -- wget -qO- -T 5 http://web/message.txt 2>/dev/null)
echo "$out" | grep -qF -- "$want" || { echo "The service did not return the ConfigMap message"; exit 1; }
