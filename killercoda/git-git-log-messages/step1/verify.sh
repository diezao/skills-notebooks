#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
[ -s "$LAB/result.txt" ] || fail "result.txt is missing or empty."
cd "$LAB/g" 2>/dev/null && git rev-parse --git-dir >/dev/null 2>&1 || fail "/root/lab/g is not a Git repository."
[ "$(git rev-list --count HEAD 2>/dev/null)" = 2 ] || fail "the repository should have exactly two commits."
[ "$(git log --format=%s)" = "$(printf 'fix typo\nadd report')" ] || fail "the commit messages should be 'fix typo' (newest) and 'add report'."
[ -z "$(git status --porcelain)" ] || fail "there are uncommitted changes."
[ "$(cat "$LAB/result.txt")" = "$(git log --format=%s)" ] || fail "result.txt should hold the commit messages, newest first."
exit 0
