#!/bin/bash
LAB=${LAB:-/root/lab}
[ "$(docker inspect -f '{{.State.Running}}' lab-web 2>/dev/null)" = true ] || { echo "lab-web is not running"; exit 1; }
docker inspect -f '{{.Config.Image}}' lab-web | grep -q '^busybox:1.36$' || { echo "lab-web must use busybox:1.36"; exit 1; }
[ "$(docker inspect -f '{{range .Mounts}}{{.RW}}{{end}}' lab-web)" = false ] || { echo "Mount the folder read-only"; exit 1; }
curl -fsS --max-time 5 localhost:8085/index.html | grep -q synthetic-site-7314 || { echo "Port 8085 does not serve the site"; exit 1; }
