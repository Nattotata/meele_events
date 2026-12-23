set shell := ["sh", "-eu", "-c"]

# The Melee Events development kit.
#
# Everything runs from the repo root. `nix develop` provides smpq, pjass,
# python3 and the AMAI scripts (as $AMAI_SCRIPTS / $AMAI_JASS); the base
# ladder maps and the two custom anchor maps are picked up from the WC3
# install and $WC3_CUSTOM - see scripts/common.sh to override.

# What this kit can do.
default:
    @just --list

# Extract war3map.j from each base map and inject the Melee Events code.
inject:
    ./scripts/inject.sh

# pjass-validate the injected scripts against AMAI's common.j + blizzard.j.
check:
    ./scripts/check.sh

# Pack Original / AMAI / AMAI Commander variants into dist/.
build:
    ./scripts/build.sh

# inject + check + build.
all: inject check build

# Copy dist/ into the WC3 maps folder (hm/Melee Events/).
install:
    ./scripts/install.sh

# Remove all build artefacts.
clean:
    rm -rf build dist

# Show the resolved paths this kit will use.
env:
    @./scripts/env.sh

# Snapshot the current game log (keeps the last 5).
logs:
    ./scripts/logs.sh archive

# Watch for finished games and snapshot each (keeps the last 5).
watch:
    ./scripts/logs.sh watch

# Export every ChaosT() string to i18n/strings.json for review/translation.
i18n:
    python3 tools/i18n.py export

# Write i18n/strings.json back into the JASS source.
i18n-apply:
    python3 tools/i18n.py apply
