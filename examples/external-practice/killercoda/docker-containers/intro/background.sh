#!/bin/bash
LAB=${LAB:-/root/lab}
set -eu
mkdir -p "$LAB/site" "$LAB/build" "$LAB/answers"
printf 'synthetic-site-7314\n' > "$LAB/site/index.html"
printf 'synthetic-image-2290\n' > "$LAB/build/msg.txt"
cat > "$LAB/build/Dockerfile" <<'EOF'
FROM busybox:1.36
COPY msg.txt /msg.txt
# TODO: add a CMD instruction that prints /msg.txt
EOF
for _ in $(seq 1 60); do docker info >/dev/null 2>&1 && break; sleep 1; done
docker pull -q busybox:1.36 >/dev/null
touch /tmp/skills-lab-ready
