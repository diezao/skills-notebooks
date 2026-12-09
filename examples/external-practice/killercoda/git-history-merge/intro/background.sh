#!/bin/bash
LAB=${LAB:-/root/lab}
set -eu
mkdir -p "$LAB/answers"
rm -rf "$LAB/atlas-notes"; git init -q -b main "$LAB/atlas-notes"; cd "$LAB/atlas-notes" || exit 1
git config user.name "Lab Author"; git config user.email "lab@example.invalid"
c() { GIT_AUTHOR_DATE="2026-01-0$1T10:00:00Z" GIT_COMMITTER_DATE="2026-01-0$1T10:00:00Z" git commit -q -m "$2"; }
printf '# Atlas notes\nStatus: draft\nNotes are checked by teh team.\n' > README.md
git add . ; c 1 "Add README"
mkdir data; printf '# Sources\n- Source A\n' > data/sources.md
git add . ; c 2 "Add sources list"
printf -- '- TODO-remove-before-publish placeholder\n' >> data/sources.md
git add . ; c 3 "Add placeholder source"
printf -- '- Source B\n' >> data/sources.md
git add . ; c 4 "Add source B"
git checkout -q -b feature/glossary
printf '# Glossary\n- Atlas: a synthetic example\n' > glossary.md
sed -i 's/^Status: draft$/Status: draft (glossary added)/' README.md
git add . ; c 5 "Add glossary"
git checkout -q main
sed -i 's/^Status: draft$/Status: reviewed/' README.md
git add . ; c 6 "Mark README reviewed"
touch /tmp/skills-lab-ready
