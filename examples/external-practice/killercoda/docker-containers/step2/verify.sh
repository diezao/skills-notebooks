#!/bin/bash
LAB=${LAB:-/root/lab}
docker image inspect lab-hello:1 >/dev/null 2>&1 || { echo "Image lab-hello:1 does not exist"; exit 1; }
out=$(docker run --rm lab-hello:1 2>&1) || { echo "The image did not run"; exit 1; }
[ "$out" = synthetic-image-2290 ] || { echo "The container printed '$out'"; exit 1; }
