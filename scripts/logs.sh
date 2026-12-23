#!/bin/sh
# Keep a short history of finished games.
#
# The map rewrites CustomMapData/EventsLog.txt every minute, so the file always
# holds the *current* game. This snapshots it into logs/EventsLog-<stamp>.txt.
#
#   logs.sh archive   snapshot the log as it stands now
#   logs.sh watch     poll for finished games and snapshot each one
#
# A new game is detected by the log shrinking: it grows all game, then resets.
set -eu
. "$(dirname "$0")/common.sh"

prune() {
  ls -1t "$MELEE_LOG_ARCHIVE"/EventsLog-*.txt 2>/dev/null |
    tail -n +"$((MELEE_LOG_KEEP + 1))" |
    while read -r f; do
      rm -f "$f"
      echo "pruned $(basename "$f")"
    done
}

archive() {
  mkdir -p "$MELEE_LOG_ARCHIVE"
  out="$MELEE_LOG_ARCHIVE/EventsLog-$(date +%Y%m%d-%H%M%S).txt"
  printf '%s' "$1" > "$out"
  lines=$(grep -c 'call Preload' "$out" || true)
  echo "archived $lines lines -> ${out#"$MELEE_ROOT"/}"
  prune
}

case "${1:-archive}" in
  archive)
    [ -f "$EVENTS_LOG" ] || die "no log at $EVENTS_LOG"
    archive "$(cat "$EVENTS_LOG")"
    ;;
  watch)
    mkdir -p "$MELEE_LOG_ARCHIVE"
    echo "watching $EVENTS_LOG (keeping last $MELEE_LOG_KEEP games)"
    prev=""
    while :; do
      if [ -f "$EVENTS_LOG" ]; then
        cur=$(cat "$EVENTS_LOG")
        if [ -n "$prev" ] && [ "$cur" != "$prev" ]; then
          if [ "$(wc -c < "$EVENTS_LOG")" -lt "$(printf '%s' "$prev" | wc -c)" ]; then
            echo "new game detected"
            archive "$prev"
          fi
        fi
        prev=$cur
      fi
      sleep 20
    done
    ;;
  *)
    die "usage: logs.sh [archive|watch]"
    ;;
esac
