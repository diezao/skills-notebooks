#!/bin/bash
LAB=${LAB:-/root/lab}
s="$LAB/count-errors.sh"
[ -f "$s" ] || { echo "Missing $s"; exit 1; }
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
cat > "$t/f.log" <<'EOF'
2026-02-01T00:00:01Z 10.0.0.1 GET /v500 200 500
2026-02-01T00:00:02Z 10.0.0.1 GET /a 500 10
2026-02-01T00:00:03Z 10.0.0.2 GET /b 404 10
2026-02-01T00:00:04Z 10.0.0.2 GET /c 599 10
2026-02-01T00:00:05Z 10.0.0.3 POST /d 502 10
2026-02-01T00:00:06Z 10.0.0.3 GET /e 200 5000
EOF
out=$(bash "$s" "$t/f.log" 2>/dev/null || true)
[ "$(echo "$out" | tr -d '[:space:]')" = 3 ] || { echo "Fixture expects 3, got '$out'"; exit 1; }
out=$(bash "$s" "$LAB/access.log" 2>/dev/null || true)
[ "$(echo "$out" | tr -d '[:space:]')" = 14 ] || { echo "access.log expects 14, got '$out'"; exit 1; }
