#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

rm -rf "$LAB/iac"
mkdir -p "$LAB/iac"
cat > "$LAB/iac/main.tf" <<'EOF'
resource "local_file" "greeting" {
  content  = "hello"
  filename = "${path.module}/hello.txt"
}
EOF

touch "$LAB/.ready"
