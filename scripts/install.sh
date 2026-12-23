#!/bin/sh
# Copy dist/ into the WC3 maps folder under hm/Melee Events/.
set -eu
. "$(dirname "$0")/common.sh"

[ -d "$DIST_DIR" ] || die "nothing to install - run 'just build' first"

dest="$WC3_INSTALL/Melee Events"
rm -rf "$dest"
mkdir -p "$dest/Original" "$dest/AMAI" "$dest/AMAI Commander"
cp -f "$DIST_DIR"/Original/*.w3x "$dest/Original/"
cp -f "$DIST_DIR"/AMAI/*.w3x "$dest/AMAI/"
cp -f "$DIST_DIR"/"AMAI Commander"/*.w3x "$dest/AMAI Commander/"

echo "installed to $dest"
