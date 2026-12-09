#!/bin/bash
LAB=${LAB:-/root/lab}
cd "$LAB/project" || exit 1
bad=$(find . -type f -perm -o+w)
[ -z "$bad" ] || { echo "Still world-writable: $bad"; exit 1; }
for f in config/app.conf data/notes.txt data/report.csv; do
  [ -w "$f" ] && [ "$(stat -c %U "$f")" = "$(stat -c %U .)" ] || { echo "Owner lost write access to $f"; exit 1; }
done
[ -x scripts/run.sh ] || { echo "scripts/run.sh is not executable"; exit 1; }
[ "$(stat -c %a data/archive.csv)" = 644 ] || { echo "data/archive.csv was changed"; exit 1; }
