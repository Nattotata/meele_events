#!/usr/bin/env python3
"""Build the map's item object data (``war3map.w3t``).

The Wanderers' Camp kegs are runes whose *effect* we want to drop. The camp
already applies its own buff on pickup (see ``ChaosKegDrink`` in
``jass/chaos_funcs.j``), but a real rune also fires its native power-up the
instant any unit touches it - and nothing in JASS can cancel that (there is no
"remove item ability", and removing the item afterwards does not undo the
effect). So instead we ship four dummy items - each a copy of a rune with its
ability list emptied - and the camps spawn those. Pickup still auto-consumes
for any unit (hero or not), but the only thing that happens is our buff.

Only the four runes the camps use get a dummy:

    rman -> ckg1   mana
    rsps -> ckg2   shielding
    rdis -> ckg3   dispel magic
    rspd -> ckg4   speed

Each dummy overrides a single field - ``iabi`` (abilList) to the empty string -
so it keeps the rune's model, icon and tint, and the camps look exactly as
before. See ``ChaosCampItem`` for the rawcodes the script hands out.

The file is written in object-data version 2 (TFT): the simple layout, with no
version-3 set table. The game reads it the same as any other map's w3t.
"""
from __future__ import annotations

import argparse
import struct
import sys

# (base rune, dummy) - mirrors ChaosCampItem in jass/chaos_funcs.j.
KEGS = [
    ("rman", "ckg1"),
    ("rsps", "ckg2"),
    ("rdis", "ckg3"),
    ("rspd", "ckg4"),
]

# Field value types (Units\UnitMetaData.slk).
TYPE_INT = 0
TYPE_REAL = 1
TYPE_UNREAL = 2
TYPE_STRING = 3


def mod(field: str, typ: int, value) -> bytes:
    """One modification: field id, type, value, then the object-id end marker.

    The end marker is 0 for custom objects; that is what real maps ship and
    what the game accepts.
    """
    out = bytearray(field.encode("latin-1"))
    out += struct.pack("<I", typ)
    if typ == TYPE_STRING:
        out += value.encode("latin-1") + b"\x00"
    elif typ in (TYPE_REAL, TYPE_UNREAL):
        out += struct.pack("<f", value)
    else:
        out += struct.pack("<i", value)
    out += b"\x00\x00\x00\x00"
    return bytes(out)


def build(items) -> bytes:
    """Serialise custom items to a version-2 war3map.w3t.

    ``items`` is an iterable of ``(base, new, [(field, type, value), ...])``.
    """
    out = bytearray(struct.pack("<I", 2))  # file version: 2 = TFT
    out += struct.pack("<I", 0)  # no original-object overrides
    out += struct.pack("<I", len(items))  # custom objects
    for base, new, mods in items:
        out += base.encode("latin-1") + new.encode("latin-1")
        out += struct.pack("<I", len(mods))
        for field, typ, value in mods:
            out += mod(field, typ, value)
    return bytes(out)


def keg_items():
    """The four camp kegs: a rune with its ability list emptied."""
    return [(base, new, [("iabi", TYPE_STRING, "")]) for base, new in KEGS]


def read(data: bytes):
    """Parse a war3map.w3t into ``[(old, new, [(field, type, value)]), ...]``.

    Handles versions 1-3; used to verify what we write (and to inspect any map).
    """
    i = 0

    def u32():
        nonlocal i
        v = struct.unpack_from("<I", data, i)[0]
        i += 4
        return v

    def four():
        nonlocal i
        v = data[i : i + 4]
        i += 4
        return v

    def read_mods():
        nonlocal i
        n = u32()
        out = []
        for _ in range(n):
            field = four()
            typ = u32()
            if typ == TYPE_STRING:
                j = data.index(b"\x00", i)
                value = data[i:j].decode("latin-1")
                i = j + 1
            elif typ in (TYPE_REAL, TYPE_UNREAL):
                value = struct.unpack_from("<f", data, i)[0]
                i += 4
            else:
                value = struct.unpack_from("<i", data, i)[0]
                i += 4
            four()  # end marker
            out.append((field.decode("latin-1"), typ, value))
        return out

    version = u32()
    objs = []
    for _ in range(2):
        n = u32()
        for _ in range(n):
            old = four().decode("latin-1")
            new = four().decode("latin-1")
            if version >= 3:
                mods = []
                for _ in range(u32()):  # set count
                    u32()  # set flag
                    mods += read_mods()
            else:
                mods = read_mods()
            objs.append((old, new, mods))
    if i != len(data):
        raise ValueError(f"trailing bytes: parsed {i} of {len(data)}")
    return version, objs


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--out", help="where to write war3map.w3t")
    ap.add_argument("--dump", metavar="PATH", help="parse a w3t and print it")
    args = ap.parse_args()

    if args.dump:
        version, objs = read(open(args.dump, "rb").read())
        print(f"version {version}, {len(objs)} object(s)")
        for old, new, mods in objs:
            print(f"  {old} -> {new}")
            for field, typ, value in mods:
                print(f"      {field} (type {typ}) = {value!r}")
        return 0

    if not args.out:
        ap.error("need --out (or --dump)")

    data = build(keg_items())
    with open(args.out, "wb") as fh:
        fh.write(data)
    print(f"wrote {args.out} ({len(data)} bytes, {len(KEGS)} keg items)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
