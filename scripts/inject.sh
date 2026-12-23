#!/bin/sh
# Extract each base map's war3map.j and inject the Melee Events code into it,
# writing build/<key>.j. Base maps themselves are never modified.
set -eu
. "$(dirname "$0")/common.sh"

command -v smpq >/dev/null 2>&1 || die "smpq not found - run inside 'nix develop'"

require_ladder 2>/dev/null || true

rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"
map_lines > "$BUILD_DIR/.maps.tsv"

while IFS="$(printf '\t')" read -r key rel name root; do
  src=$(map_path "$root" "$rel")
  [ -f "$src" ] || die "base map not found: $src"

  tmp=$(mktemp -d)
  if ! ( cd "$tmp" && smpq -x "$src" war3map.j >/dev/null 2>&1 ); then
    rm -rf "$tmp"
    die "could not extract war3map.j from $src"
  fi

  python3 "$MELEE_ROOT/tools/inject.py" \
    --src "$tmp/war3map.j" \
    --globals "$MELEE_ROOT/jass/chaos_globals.j" \
    --funcs "$MELEE_ROOT/jass/chaos_funcs.j" \
    --out "$BUILD_DIR/$key.j"

  rm -rf "$tmp"
done < "$BUILD_DIR/.maps.tsv"
