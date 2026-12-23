#!/bin/sh
# pjass-validate every injected script against AMAI's common.j + blizzard.j.
set -eu
. "$(dirname "$0")/common.sh"

require_jass
[ -f "$BUILD_DIR/.maps.tsv" ] || die "run 'just inject' first"

fail=0
printf '%-14s %s\n' "map" "result"
while IFS="$(printf '\t')" read -r key rel name root; do
  j=$BUILD_DIR/$key.j
  [ -f "$j" ] || die "missing $j - run 'just inject'"
  if out=$("$PJASS" "$AMAI_JASS/common.j" "$AMAI_JASS/blizzard.j" "$j" 2>&1); then
    printf '%-14s ok\n' "$key"
  else
    printf '%-14s FAIL\n' "$key"
    printf '%s\n' "$out" | grep -vE 'Parse successful' || true
    fail=1
  fi
done < "$BUILD_DIR/.maps.tsv"

[ "$fail" -eq 0 ] || die "validation failed"
