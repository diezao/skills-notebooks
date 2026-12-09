#!/bin/bash
LAB=${LAB:-/root/lab}
cd "$LAB/atlas-notes" || exit 1
git rev-parse --verify -q fix/typo >/dev/null || { echo "Branch fix/typo does not exist"; exit 1; }
base=$(git merge-base main fix/typo)
[ "$(git diff --name-only "$base" fix/typo)" = README.md ] || { echo "fix/typo must change only README.md"; exit 1; }
! git show fix/typo:README.md | grep -qw teh || { echo "The typo is still in README.md on fix/typo"; exit 1; }
git log -1 --format=%s fix/typo | grep -q '^fix:' || { echo "Commit message must start with 'fix:'"; exit 1; }
