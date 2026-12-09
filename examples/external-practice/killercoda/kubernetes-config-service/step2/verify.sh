#!/bin/bash
p=$(kubectl -n lab get deployment web -o jsonpath='{.spec.template.spec.containers[0].readinessProbe.httpGet.path}:{.spec.template.spec.containers[0].readinessProbe.httpGet.port}' 2>/dev/null)
[ "$p" = "/:80" ] || { echo "Deployment web needs an HTTP readiness probe on / port 80 (found '$p')"; exit 1; }
r=$(kubectl -n lab get deployment web -o jsonpath='{.status.readyReplicas}' 2>/dev/null)
[ "$r" = 2 ] || { echo "Ready replicas: '${r:-0}', expected 2"; exit 1; }
