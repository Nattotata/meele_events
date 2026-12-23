# Melee Events

A Warcraft III **melee event director**: a set of timed, neutral events that
disrupt an otherwise ordinary melee game — wandering camps, a merchant caravan,
a dragon roost, warbands that fight each other, a haunted crypt, and a Lord of
Terror who is not there to make friends.

Everything lives in `jass/chaos_funcs.j` and `jass/chaos_globals.j`, injected
into a map's `war3map.j` at build time. Nothing about the source maps is
rewritten; each variant is produced fresh from the base map.

## What this kit builds

For each base map it emits three variants:

| Variant | Contents |
|---|---|
| `Original` | base map + injected `war3map.j` |
| `AMAI` | + AMAI's `Scripts/*.ai` (smarter bots) |
| `AMAI Commander` | + AMAI's `Scripts/*.ai` and `Scripts/Blizzard.j` |

## Quick start

```sh
nix develop          # smpq, pjass, python3, just, and the AMAI scripts
just env             # show the resolved paths
just all             # inject + check + build
just install         # copy dist/ into the WC3 maps folder
```

## The flake

`flake.nix` has three inputs:

- **nixpkgs** — tooling.
- **pjass** — [`lep/pjass`](https://github.com/lep/pjass), the JASS syntax
  checker, built from its own flake.
- **amai** — the **AMAI bots**, pinned to the
  [`SMUnlimited/AMAI`](https://github.com/SMUnlimited/AMAI) `3.8.1` release zip.
  It ships the compiled `Scripts/REFORGED/*.ai` we pack, plus `REFORGED/common.j`
  and `REFORGED/blizzard.j` which pjass needs as a prelude.

`nix flake update amai` bumps the bots; change the version by editing the URL in
`flake.nix`.

The flake normalises the release into one tree:

```
$out/scripts/{common,elf,human,orc,undead}.ai   + Blizzard.j
$out/jass/{common.j,blizzard.j}                 (pjass prelude)
```

and the dev shell exports it as `$AMAI_SCRIPTS` and `$AMAI_JASS`.

## Recipes

| Recipe | What it does |
|---|---|
| `just inject` | extract `war3map.j` from each base map, inject the Melee Events code → `build/<key>.j` |
| `just check` | pjass-validate every injected script |
| `just build` | pack the three variants into `dist/` |
| `just all` | `inject` + `check` + `build` |
| `just install` | copy `dist/` into the WC3 maps folder |
| `just env` | print resolved paths and the map table |
| `just clean` | remove `build/` and `dist/` |
| `just logs` | snapshot the current game log into `logs/` (keeps the last 5) |
| `just watch` | poll for finished games and snapshot each (keeps the last 5) |

## Logs

The map writes `Documents\Warcraft III\CustomMapData\EventsLog.txt` — the
whole event log — every 60 seconds, and again the moment a player wins or
loses. The file is rewritten each time (`PreloadGenEnd` never appends), so it
always holds the **current** game.

Observers get this too; the write is done by the local game client, not by
input. (There is no `EVENT_GAME_END`, and observers are never
victory/defeat, so the periodic write is what covers them.)

For history, `just logs` snapshots the current file into
`logs/EventsLog-<timestamp>.txt` and prunes to the last 5. `just watch` does
that automatically, detecting a new game by the log shrinking (it grows all
game, then resets). Point `MELEE_LOG_ARCHIVE` / `MELEE_LOG_KEEP` elsewhere if
you want more than 5, and set `EVENTS_LOG` if the game stores its log
somewhere unusual.

## Maps

The map table is `maps/maps.tsv` — `key`, base map, output name, root:

| key | base map | output |
|---|---|---|
| `echo` | `Season1/(2)EchoIsles.w3x` | `(2)MeleeEvents_EchoIsles` |
| `lost` | `Season9/(4)LostTemple_LV.w3x` | `(4)MeleeEvents_LostTemple` |
| `gnoll` | `Season9/(6)GnollWood.w3x` | `(6)MeleeEvents_GnollWood` |
| `battleground` | `Season9/(8)Battleground_LV.w3x` | `(8)MeleeEvents_Battleground` |
| `rag` | `(12)RagnaroK-387.w3x` | `(12)MeleeEvents_RagnaroK` |
| `broken` | `(24)BrokenCity.w3x` | `(24)MeleeEvents_BrokenCity` |

Add a row to build another map. `root` picks where the base map comes from:

- `LADDER` — Blizzard ladder maps, relative to `$WC3_LADDER`
- `CUSTOM` — third-party anchors, relative to `$WC3_CUSTOM`
- `ABS` — the path is used verbatim

## Events

The canonical list — use the **id** or the exact **name** and there is nothing
to misread. "The crypt" is ambiguous; these are not.

| id | English | Czech | Button | What it spawns |
|---|---|---|---|---|
| 1 | Outland Portal *(retired)* | Outlandský portál | Portal | a demon gate |
| 2 | Inferno | Inferno | Inferno | an infernal meteor on every base and every worked gold mine, then roaming meteors |
| 3 | Merchant Caravan | Kupecká karavana | Karavana | mercenaries and pack mules crossing the map |
| 4 | Wanderers' Camp | Tábor pocestných | Tábor | peaceful buff camps, one per player (max 4) |
| 5 | Demon Awakening *(retired)* | Probuzení démonů | Oltář | a **sealed shrine mid-map ringed by demon bloodfiends**; demons pour out when struck |
| 6 | Dragon Roost | Dračí hnízdo | Drak | an unclaimed egg; the mother dragon when taken |
| 7 | Lord of Terror | Pán hrůzy | Diablo | one Diablo-style boss |
| 8 | Skirmish | Potyčka | Potyčka | two named warbands that fight each other |
| 9 | Haunted Souls | Prokleté duše | Duchové | invisible ghosts that hunt workers |
| 10 | Roving Beast | Toulavá příšera | Tulák | big named wandering beasts, one ability each |
| 11 | Draenei Refuge *(retired)* | Draenejské útočiště | Draenej | a draenei camp |
| 12 | Murloc Storm | Bouře murloků | Murloci | night, lightning, and a murloc tide on every base |
| 13 | Goblin Raid | Gobliní nájezd | Goblini | zeppelins and a goblin mob on the richest player |

"Retired" means it is out of the auto/random rotation (`chEnabled` off) but can
still be fired by hand — `-events awaken`, or its menu button.

Two events were confused once, so name them precisely:

- **Demon Awakening (5)** plants a **Sacrificial Altar / sealed shrine** mid-map,
  ringed by **demon bloodfiends** — the "crypt guarded by demons".
- **Haunted Souls (9)** used to plant a **Tomb of Relics** (`utom`) for ghosts
  to pour from. That prop is gone; the ghosts now seep in from the wilds.

## Configuration

`scripts/common.sh` resolves everything and can be overridden by env:

| Variable | Default | Meaning |
|---|---|---|
| `WC3_LADDER` | auto-detected Steam Proton prefix, or `~/Documents/Warcraft III/Maps/Download` | Blizzard ladder maps |
| `WC3_CUSTOM` | `~/Downloads/w3maps` | the custom anchor maps |
| `WC3_INSTALL` | `$WC3_LADDER/hm` | where `just install` writes |
| `AMAI_SCRIPTS` | set by `nix develop` | compiled bots |
| `AMAI_JASS` | set by `nix develop` | pjass prelude |
| `PJASS` | `pjass` | the checker binary |

The base maps are **not** in this repo — they are Blizzard's ladder maps plus a
couple of third-party originals, referenced from your install.

## Editing the events

Most work happens in `jass/chaos_funcs.j` (all events, UI, scheduler) and
`jass/chaos_globals.j`. After editing, the loop is:

```sh
just all      # or: just inject && just check
```

`check` is the important half — pjass catches undeclared functions, type errors
and locals-after-statements before the map ever loads.

`chaos-models.md` is a catalogue of every base unit model available for events,
with the raw codes to spawn them.

## Layout

```
jass/         the Melee Events source (injected into war3map.j)
tools/        inject.py - splices globals + funcs + ChaosInit into a map script
              w3t.py    - builds war3map.w3t (the camp keg items)
maps/         maps.tsv - the map table
scripts/      the build steps driven by the justfile
chaos-models.md
```
