#!/usr/bin/env python3
"""Inject the Melee Events code into a map's war3map.j.

Spliced in three places:

* the globals block, just before the map's ``endglobals``
* the function block, just before ``function main``
* a ``call ChaosInit(  )`` right after the existing ``call InitGlobals( ... )``

The map script is passed through byte-for-byte otherwise, preserving its line
endings and its (often UTF-8-in-latin1) encoding, so ``latin-1`` is used as a
transparent byte channel rather than a real decoding.
"""
from __future__ import annotations

import argparse
import re
import sys


def read(path: str) -> str:
    with open(path, "r", encoding="latin-1", newline="") as fh:
        return fh.read()


def write(path: str, text: str) -> None:
    with open(path, "w", encoding="latin-1", newline="") as fh:
        fh.write(text)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--src", required=True, help="base map's war3map.j")
    ap.add_argument("--globals", required=True, help="jass/chaos_globals.j")
    ap.add_argument("--funcs", required=True, help="jass/chaos_funcs.j")
    ap.add_argument("--out", required=True, help="where to write the injected war3map.j")
    args = ap.parse_args()

    src = read(args.src)
    raw_globals = read(args.globals)
    funcs = read(args.funcs)

    # Match the map file's own line ending.
    nl = "\r\n" if "\r\n" in src else "\n"

    def to_nl(text: str) -> str:
        return text.replace("\r\n", "\n").replace("\n", nl)

    # Carve the inside out of the kit's `globals ... endglobals` wrapper; the
    # map already has its own globals block that we extend.
    body = raw_globals.split("globals", 1)[1].rsplit("endglobals", 1)[0]
    body = body.strip("\n") + "\n"

    if src.count("endglobals") != 1:
        sys.exit(f"expected exactly one endglobals, found {src.count('endglobals')}")
    i = src.find("endglobals")
    src = src[:i] + to_nl(body) + to_nl("\n") + src[i:]

    anchor = "function main takes nothing returns nothing"
    if src.count(anchor) != 1:
        sys.exit(f"expected exactly one `{anchor}`, found {src.count(anchor)}")
    j = src.find(anchor)
    src = src[:j] + to_nl(funcs) + to_nl("\n") + src[j:]

    m = re.search(r"call InitGlobals\([^)]*\)", src)
    if not m:
        sys.exit("no `call InitGlobals( ... )` found to hang ChaosInit off")
    k = src.find(m.group(0))
    k = src.find(nl, k) + len(nl)
    src = src[:k] + to_nl("    call ChaosInit(  )\n") + src[k:]

    write(args.out, src)
    print(f"injected {args.src} -> {args.out} ({len(src)} bytes)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
