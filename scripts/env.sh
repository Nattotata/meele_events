#!/bin/sh
# Print the resolved paths and the map table.
set -eu
. "$(dirname "$0")/common.sh"

printf '%-14s %s\n' \
  "repo"        "$MELEE_ROOT" \
  "WC3_LADDER"  "${WC3_LADDER:-<not found>}" \
  "WC3_CUSTOM"  "$WC3_CUSTOM" \
  "WC3_INSTALL" "$WC3_INSTALL" \
  "AMAI_SCRIPTS" "${AMAI_SCRIPTS:-<unset>}" \
  "AMAI_JASS"   "${AMAI_JASS:-<unset>}" \
  "EVENTS_LOG"  "$EVENTS_LOG" \
  "LOGS"        "$MELEE_LOG_ARCHIVE (keep ${MELEE_LOG_KEEP})" \
  "PJASS"       "$PJASS"

echo
printf '%-14s %-42s %s\n' "key" "base map" "output name"
map_lines | while IFS="$(printf '\t')" read -r key rel name root; do
  printf '%-14s %-42s %s\n' "$key" "$(map_path "$root" "$rel")" "$name"
done
