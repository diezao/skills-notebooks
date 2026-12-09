#!/bin/bash
LAB=${LAB:-/root/lab}
f="$LAB/answers/commit.txt"
[ -f "$f" ] || { echo "Missing $f"; exit 1; }
want=$(git -C "$LAB/atlas-notes" log --all -S'TODO-remove-before-publish' --format=%H | tail -1)
[ "$(tr -d '[:space:]' < "$f")" = "$want" ] || { echo "That is not the commit that introduced the text."; exit 1; }
