#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

cat > "$LAB/auth.log" <<'EOF'
Nov 29 10:00:01 host sshd[1]: Failed password for root from 10.0.0.9 port 4022 ssh2
Nov 29 10:00:03 host sshd[1]: Failed password for admin from 10.0.0.9 port 4023 ssh2
Nov 29 10:00:05 host sshd[1]: Accepted password for ana from 10.0.0.4 port 5000 ssh2
Nov 29 10:00:07 host sshd[1]: Failed password for root from 10.0.0.9 port 4031 ssh2
Nov 29 10:00:09 host sshd[1]: Failed password for guest from 10.0.0.7 port 4100 ssh2
EOF

touch "$LAB/.ready"
