#!/bin/sh
# Pack the three variants of every map into dist/:
#   Original/        base map + injected war3map.j
#   AMAI/            + AMAI Scripts/*.ai
#   AMAI Commander/  + AMAI Scripts/*.ai + Scripts/Blizzard.j
set -eu
. "$(dirname "$0")/common.sh"

require_amai
[ -f "$BUILD_DIR/.maps.tsv" ] || die "run 'just inject' first"

AI="Scripts/common.ai Scripts/elf.ai Scripts/human.ai Scripts/orc.ai Scripts/undead.ai"

# Stage the AMAI scripts at the archive paths the game expects.
stage_ai=$BUILD_DIR/stage-amai
rm -rf "$stage_ai"
mkdir -p "$stage_ai/Scripts"
for f in common elf human orc undead; do
  cp -f "$AMAI_SCRIPTS/$f.ai" "$stage_ai/Scripts/$f.ai"
done
cp -f "$AMAI_SCRIPTS/Blizzard.j" "$stage_ai/Scripts/Blizzard.j"

# A Czech-capable UI font. The game's default face is Fonts\FRIZQT__.TTF, so
# overriding that file makes the whole map UI (frames included) Czech-capable.
# war3mapSkin.txt [CustomSkin] additionally points every font class at the same
# face - BlzFrameSetFont is a no-op on TEXT frames, so this skin override is the
# supported map-side way to reach the on-screen labels.
stage_font=$BUILD_DIR/stage-font
rm -rf "$stage_font"
mkdir -p "$stage_font/Fonts"
cp -f "$MELEE_ROOT/assets/FrizQuadrataTT.ttf" "$stage_font/Fonts/FRIZQT__.TTF"
cp -f "$MELEE_ROOT/assets/FrizQuadrataTT.ttf" "$stage_font/czech.ttf"
cp -f "$MELEE_ROOT/assets/war3mapSkin.txt" "$stage_font/war3mapSkin.txt"

# Item object data: the camp kegs are copies of runes with their power-up
# ability stripped, so a pickup fires only the camp buff and never the rune's
# own effect. See tools/w3t.py.
stage_obj=$BUILD_DIR/stage-obj
rm -rf "$stage_obj"
mkdir -p "$stage_obj"
python3 "$MELEE_ROOT/tools/w3t.py" --out "$stage_obj/war3map.w3t" >/dev/null

rm -rf "$DIST_DIR"
mkdir -p "$DIST_DIR/Original" "$DIST_DIR/AMAI" "$DIST_DIR/AMAI Commander"

while IFS="$(printf '\t')" read -r key rel name root; do
  base=$(map_path "$root" "$rel")
  inj=$BUILD_DIR/$key.j
  [ -f "$base" ] || die "base map not found: $base"
  [ -f "$inj" ] || die "missing $inj - run 'just inject'"

  orig="$DIST_DIR/Original/$name.w3x"
  cp -f "$base" "$orig"

  # inject the script
  ws=$BUILD_DIR/stage-wm
  rm -rf "$ws"
  mkdir -p "$ws"
  cp -f "$inj" "$ws/war3map.j"
  ( cd "$ws" && smpq -f -a "$orig" war3map.j >/dev/null )
  ( cd "$stage_font" && smpq -f -a "$orig" Fonts/FRIZQT__.TTF czech.ttf war3mapSkin.txt >/dev/null )
  ( cd "$stage_obj" && smpq -f -a "$orig" war3map.w3t >/dev/null )

  # + AMAI
  ai="$DIST_DIR/AMAI/${name}_amai.w3x"
  cp -f "$orig" "$ai"
  ( cd "$stage_ai" && smpq -a "$ai" $AI >/dev/null )

  # + AMAI Commander
  cmd="$DIST_DIR/AMAI Commander/${name}_amai_commander.w3x"
  cp -f "$orig" "$cmd"
  ( cd "$stage_ai" && smpq -a "$cmd" $AI Scripts/Blizzard.j >/dev/null )

  printf '%-64s\n' "$name"
done < "$BUILD_DIR/.maps.tsv"

echo
echo "built into $DIST_DIR:"
find "$DIST_DIR" -name '*.w3x' | sort | while read -r f; do
  printf '  %-72s files=%s\n' "${f#$DIST_DIR/}" "$(smpq -l "$f" 2>/dev/null | wc -l)"
done
