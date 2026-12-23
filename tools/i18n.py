#!/usr/bin/env python3
"""Extract / apply the JASS strings as an editable JSON catalogue.

The game needs every string inline in war3map.j, so unlike paraglide we cannot
load JSON at runtime. Instead the JSON is a mirror of the source:

    i18n/strings.json   { "<id>": { "en": "...", "cs": "..." }, ... }

* ``export``  scans jass/*.j for ``ChaosT("<en>", "<cs>")`` and writes the JSON.
* ``apply``   reads the JSON and rewrites those literals from it.

``<id>`` is a short hash of the *English* literal, so it is stable as long as
the English stays put. Edit the JSON, run ``just i18n-apply``, rebuild.

Files are read and written as UTF-8: the JASS source is UTF-8, so we round-trip
real characters (the injector's latin-1 channel is a byte-passthrough and does
not care).
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
JASS = ROOT / "jass"
CATALOGUE = ROOT / "i18n" / "strings.json"

# ChaosT( "<en>" , "<cs>" )   - JASS literals use \" and \\ escapes
CALL = re.compile(r'ChaosT\(\s*("(?:[^"\\]|\\.)*")\s*,\s*("(?:[^"\\]|\\.)*")\s*\)')


def unescape(lit: str) -> str:
    return lit[1:-1].replace('\\"', '"').replace("\\\\", "\\")


def escape(txt: str) -> str:
    return '"' + txt.replace("\\", "\\\\").replace('"', '\\"') + '"'


def key_for(en_literal: str) -> str:
    return hashlib.sha1(en_literal.encode("utf-8")).hexdigest()[:12]


def sources() -> list[Path]:
    return sorted(JASS.glob("*.j"))


def cmd_export(_args) -> int:
    entries: dict[str, dict[str, str]] = {}
    for path in sources():
        text = path.read_text(encoding="utf-8")
        for en, cs in CALL.findall(text):
            entries[key_for(en)] = {"en": unescape(en), "cs": unescape(cs)}
    CATALOGUE.parent.mkdir(parents=True, exist_ok=True)
    if CATALOGUE.exists():
        old = json.loads(CATALOGUE.read_text(encoding="utf-8"))
        if old != entries:
            missing = sorted(set(old) - set(entries))
            if missing:
                print(f"note: {len(missing)} id(s) no longer in the source (kept out)")
    CATALOGUE.write_text(
        json.dumps(entries, ensure_ascii=False, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )
    print(f"exported {len(entries)} strings -> {CATALOGUE.relative_to(ROOT)}")
    return 0


def cmd_apply(_args) -> int:
    entries = json.loads(CATALOGUE.read_text(encoding="utf-8"))
    total = applied = orphans = 0
    for path in sources():
        text = path.read_text(encoding="utf-8")

        def sub(m: re.Match[str]) -> str:
            nonlocal total, applied, orphans
            total += 1
            en = m.group(1)
            e = entries.get(key_for(en))
            if not e:
                orphans += 1
                return m.group(0)
            applied += 1
            return f"ChaosT({escape(e['en'])}, {escape(e['cs'])})"

        new = CALL.sub(sub, text)
        if new != text:
            path.write_text(new, encoding="utf-8")
    print(f"applied {applied}/{total} strings from {CATALOGUE.relative_to(ROOT)}")
    if orphans:
        print(f"warning: {orphans} source string(s) not in the JSON - run 'just i18n' first")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("mode", choices=("export", "apply"))
    args = ap.parse_args()
    return {"export": cmd_export, "apply": cmd_apply}[args.mode](args)


if __name__ == "__main__":
    sys.exit(main())
