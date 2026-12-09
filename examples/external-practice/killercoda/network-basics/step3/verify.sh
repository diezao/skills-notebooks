#!/bin/bash
LAB=${LAB:-/root/lab}
want=$(python3 - "$LAB/subnet-task.txt" <<'EOF'
import ipaddress, sys
n = ipaddress.ip_interface(open(sys.argv[1]).read().strip()).network
print(n.network_address, n.broadcast_address, n.num_addresses - 2)
EOF
)
got=$(tr -s '[:space:]' ' ' < "$LAB/answers/subnet.txt" 2>/dev/null | sed 's/ *$//')
[ "$got" = "$want" ] || { echo "Expected the network, broadcast and usable-host count."; exit 1; }
