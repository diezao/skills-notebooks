#!/bin/bash
# Check for step 1. Exit code 0 means the step is done.
LAB="${LAB_ROOT:-/root/lab}"
fail() { echo "Not yet: $*"; exit 1; }
art="$LAB/build/app.tar"; sum="$LAB/build/app.tar.sha256"
[ -f "$art" ] || fail "app.tar is missing."
[ "$(sha256sum "$art" | cut -d' ' -f1)" = 892f442077b3cfb0c8066d5ffb7d11508b1f22a43ddf25ed172382dd5b7a297c ] || fail "app.tar was changed. Restart the scenario to get the original back."
[ -s "$sum" ] || fail "app.tar.sha256 is missing or empty."
[ "$(wc -l < "$sum")" = 1 ] || fail "app.tar.sha256 should hold exactly one line."
(cd "$LAB/build" && sha256sum -c app.tar.sha256 >/dev/null 2>&1) || fail "sha256sum -c does not accept app.tar.sha256."
exit 0
