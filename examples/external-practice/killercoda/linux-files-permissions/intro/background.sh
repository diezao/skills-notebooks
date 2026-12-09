#!/bin/bash
LAB=${LAB:-/root/lab}
set -eu
mkdir -p "$LAB/project"/{scripts,data,shared,config} "$LAB/answers" "$LAB/.state"
cd "$LAB/project" || exit 1
printf '#!/bin/sh\necho "synthetic job"\n' > scripts/run.sh;  chmod 644 scripts/run.sh
printf 'id,value\n1,10\n2,20\n' > data/report.csv;           chmod 666 data/report.csv
printf 'synthetic note\n' > data/notes.txt;                  chmod 666 data/notes.txt
printf 'id,value\n9,90\n' > data/archive.csv;                chmod 644 data/archive.csv
printf 'mode=demo\n' > config/app.conf;                      chmod 666 config/app.conf
chmod 755 shared
getent group labteam >/dev/null || groupadd labteam
printf '%s\n' config/app.conf data/notes.txt data/report.csv > "$LAB/.state/world-writable.txt"
touch /tmp/skills-lab-ready
