#!/bin/bash
LAB=${LAB:-/root/lab}
cd "$LAB/atlas-notes" || exit 1
[ "$(git rev-parse --abbrev-ref HEAD)" = main ] || { echo "Be on main"; exit 1; }
[ -z "$(git ls-files -u)" ] || { echo "There are still unresolved paths"; exit 1; }
[ "$(git rev-list --parents -n1 HEAD | wc -w)" = 3 ] || { echo "HEAD is not a merge commit"; exit 1; }
git merge-base --is-ancestor feature/glossary HEAD || { echo "feature/glossary is not merged"; exit 1; }
! grep -qE '^(<<<<<<<|=======|>>>>>>>)' README.md || { echo "Conflict markers remain in README.md"; exit 1; }
grep -q 'reviewed' README.md && grep -q 'glossary added' README.md || { echo "The status line must keep 'reviewed' and 'glossary added'"; exit 1; }
[ -f glossary.md ] || { echo "glossary.md is missing"; exit 1; }
