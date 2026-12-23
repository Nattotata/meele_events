#!/bin/sh
# Shared configuration for the Melee Events kit scripts. Source it, don't run it.
#
#   . "$(dirname "$0")/common.sh"

MELEE_ROOT=$(cd "$(dirname "$0")/.." && pwd)

# --- base map locations -----------------------------------------------------

# Blizzard ladder maps (Season1/, Season9/, ...). Auto-detected from a Steam
# Proton prefix or a plain Documents\Warcraft III install; override with
# WC3_LADDER.
if [ -z "${WC3_LADDER:-}" ]; then
  for d in \
    $HOME/.local/share/Steam/steamapps/compatdata/*/pfx/drive_c/users/*/"Documents/Warcraft III/Maps/Download" \
    "$HOME/Documents/Warcraft III/Maps/Download"
  do
    if [ -d "$d/Season9" ] || [ -d "$d/Season1" ]; then
      WC3_LADDER=$d
      break
    fi
  done
fi

# The two custom anchor maps.
: "${WC3_CUSTOM:=$HOME/Downloads/w3maps}"

# Where `just install` drops the finished maps.
: "${WC3_INSTALL:=${WC3_LADDER:-}/hm}"

BUILD_DIR=$MELEE_ROOT/build
DIST_DIR=$MELEE_ROOT/dist
MAPS_TSV=$MELEE_ROOT/maps/maps.tsv

# The game drops its log dump here (Documents\Warcraft III\CustomMapData).
if [ -n "${WC3_LADDER:-}" ]; then
  WC3_ROOT=$(dirname "$(dirname "$WC3_LADDER")")
fi
: "${EVENTS_LOG:=${WC3_ROOT:-}/CustomMapData/EventsLog.txt}"

# `just logs` / `just watch` archive finished games here.
: "${MELEE_LOG_ARCHIVE:=$MELEE_ROOT/logs}"
: "${MELEE_LOG_KEEP:=5}"

# --- helpers ----------------------------------------------------------------

die() { printf 'error: %s\n' "$*" >&2; exit 1; }

map_path() {
  case "$1" in
    LADDER) printf '%s/%s' "$WC3_LADDER" "$2" ;;
    CUSTOM) printf '%s/%s' "$WC3_CUSTOM" "$2" ;;
    ABS)    printf '%s' "$2" ;;
    *)      printf '%s/%s' "$(dirname "$MAPS_TSV")" "$2" ;;
  esac
}

# Read maps.tsv, skipping blanks and comments. Usage:
#   map_lines | while IFS="$(printf '\t')" read -r key rel name root; do ... done
map_lines() {
  grep -v '^[[:space:]]*#' "$MAPS_TSV" | grep -v '^[[:space:]]*$'
}

require_ladder() {
  [ -n "${WC3_LADDER:-}" ] || die "could not find the WC3 ladder maps; set WC3_LADDER"
  [ -d "$WC3_LADDER" ] || die "WC3_LADDER does not exist: $WC3_LADDER"
}

require_amai() {
  : "${AMAI_SCRIPTS:?AMAI_SCRIPTS unset - run inside 'nix develop', or export it}"
  [ -d "$AMAI_SCRIPTS" ] || die "AMAI_SCRIPTS is not a directory: $AMAI_SCRIPTS"
}

require_jass() {
  : "${AMAI_JASS:?AMAI_JASS unset - run inside 'nix develop', or export it}"
  [ -f "$AMAI_JASS/common.j" ] || die "no common.j under AMAI_JASS=$AMAI_JASS"
}

PJASS=${PJASS:-pjass}
