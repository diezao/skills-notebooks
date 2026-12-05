#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
expected=$(python3 - "$LAB/dns.cap" <<'EOF'
import struct, sys
b = open(sys.argv[1], 'rb').read()
n, off = 0, 24
while off + 16 <= len(b):
    incl = struct.unpack('<I', b[off + 8:off + 12])[0]
    off += 16 + incl
    n += 1
print(n)
EOF
)
[ "$expected" = 38 ] || fail "the capture file /root/lab/dns.cap is missing or was changed."
[ "$(tr -d '[:space:]' < "$LAB/result.txt")" = "$expected" ] || fail "result.txt should hold only the number of packets."
exit 0
