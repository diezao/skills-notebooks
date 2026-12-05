#!/bin/bash
# Prepares the synthetic files and state for this lab. Safe to run again:
# it rebuilds the lab folder from scratch. Nothing is downloaded and no
# secret or personal data is used.
set -u
LAB="${LAB_ROOT:-/root/lab}"
rm -f "$LAB/.ready"
mkdir -p "$LAB"
rm -f "$LAB/result.txt"

python3 - "$LAB/dns.cap" <<'EOF'
import struct, sys

def csum(b):
    if len(b) % 2:
        b += b'\0'
    s = sum(struct.unpack('!%dH' % (len(b) // 2), b))
    while s >> 16:
        s = (s & 0xFFFF) + (s >> 16)
    return ~s & 0xFFFF

def packet(i):
    name = b'\x04host%s\x07example\x04test\x00' % (b'%02d' % i)
    dns = struct.pack('!HHHHHH', 0x1000 + i, 0x0100, 1, 0, 0, 0) + name + struct.pack('!HH', 1, 1)
    udp = struct.pack('!HHHH', 40000 + i, 53, 8 + len(dns), 0) + dns
    hdr = struct.pack('!BBHHHBBH4s4s', 0x45, 0, 20 + len(udp), i, 0, 64, 17, 0,
                      bytes([192, 0, 2, 10]), bytes([192, 0, 2, 53]))
    hdr = hdr[:10] + struct.pack('!H', csum(hdr)) + hdr[12:]
    eth = bytes.fromhex('020000000002') + bytes.fromhex('020000000001') + b'\x08\x00'
    return eth + hdr + udp

with open(sys.argv[1], 'wb') as f:
    f.write(struct.pack('<IHHiIII', 0xA1B2C3D4, 2, 4, 0, 0, 65535, 1))
    for i in range(38):
        p = packet(i)
        f.write(struct.pack('<IIII', 1700000000 + i, 0, len(p), len(p)) + p)
EOF

touch "$LAB/.ready"
