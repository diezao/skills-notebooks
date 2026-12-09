#!/bin/bash
LAB=${LAB:-/root/lab}
got=$(stat -c '%a %G' "$LAB/project/shared")
[ "$got" = "2775 labteam" ] || { echo "Got '$got', expected '2775 labteam'"; exit 1; }
