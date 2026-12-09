#!/bin/bash
LAB=${LAB:-/root/lab}
set -eu
mkdir -p "$LAB/answers"
awk 'BEGIN{
  n=split("/api/items:7:30 /api/orders:4:25 /api/login:2:20 /health:1:40 /static/app.js:0:35",p," ");
  t=0
  for(i=1;i<=n;i++){ split(p[i],a,":")
    for(k=1;k<=a[2]+a[3];k++){
      status=(k<=a[2])?((k%2)?503:500):200; t++
      printf "2026-01-05T10:%02d:%02dZ 10.0.0.%d GET %s %d %d\n", int(t/60)%60, t%60, (t%9)+1, a[1], status, 100+(t*37)%900 } } }' > "$LAB/access.log"
touch /tmp/skills-lab-ready
