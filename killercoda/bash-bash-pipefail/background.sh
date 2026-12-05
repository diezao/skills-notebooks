#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

cat > "$LAB/job.sh" <<'EOF'
#!/bin/bash
# Synthetic job. MODE chooses how the shell treats pipeline errors.
MODE="${MODE:-plain}"
case "$MODE" in
  plain) ;;
  pipefail) set -o pipefail ;;
  *) echo "MODE must be plain or pipefail" >&2; exit 2 ;;
esac
# Stage one fails on purpose; stage two succeeds.
false | true
echo "$MODE:$?"
EOF
chmod +x "$LAB/job.sh"

touch "$LAB/.ready"
