#!/bin/bash
LAB=${LAB:-/root/lab}
[ "$(docker inspect -f '{{.State.ExitCode}}' lab-job 2>/dev/null)" = 0 ] || { echo "lab-job did not finish with exit code 0"; exit 1; }
[ "$(docker logs lab-job 2>&1)" = "hello atlas" ] || { echo "lab-job did not print exactly 'hello atlas'"; exit 1; }
docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' lab-job | grep -qx 'LAB_NAME=atlas' || { echo "LAB_NAME=atlas is not set on lab-job"; exit 1; }
