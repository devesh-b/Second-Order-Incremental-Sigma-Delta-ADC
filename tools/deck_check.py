#!/usr/bin/env python3
"""Check the SPICE decks kept under simulations/<topic>/decks/.

    python3 tools/deck_check.py [ROOT]     exit 1 on any problem

For every simulations/<topic>/ folder that has a decks/ folder:
  - each deck path quoted in the topic README (`decks/...`, globs allowed) exists;
  - each deck file is quoted in the README (by path or by glob);
  - each `.include` / `.lib` target is either under `$PDK_ROOT/sky130A/` (the placeholder for the PDK) or a file that
    exists in the repository (relative to the deck, or to the repository root);
  - no deck has an absolute path other than the `$PDK_ROOT` placeholder.
"""
import glob
import os
import re
import sys

ROOT = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EXT = (".cir", ".sp", ".spice")
bad, ndecks = [], 0
for topic in sorted(glob.glob(os.path.join(ROOT, "simulations", "*", ""))):
    dd = os.path.join(topic, "decks")
    if not os.path.isdir(dd):
        continue
    readme = os.path.join(topic, "README.md")
    text = open(readme, encoding="utf-8").read() if os.path.isfile(readme) else ""
    quoted = [m.group(1) for m in re.finditer(r"`(decks/[^`\s]+)`", text)]
    quoted_files = set()
    for q in quoted:
        hits = glob.glob(os.path.join(topic, q))
        if not hits:
            bad.append(f"{os.path.relpath(readme, ROOT)}: quotes {q}, no such deck")
        quoted_files.update(os.path.abspath(h) for h in hits)
    for d, _, fs in os.walk(dd):
        for f in sorted(fs):
            p = os.path.join(d, f)
            rel = os.path.relpath(p, ROOT)
            if not f.endswith(EXT):
                bad.append(f"{rel}: not a deck file")
                continue
            ndecks += 1
            if os.path.abspath(p) not in quoted_files:
                bad.append(f"{rel}: not listed in the topic README")
            for ln in open(p, encoding="utf-8", errors="replace"):
                m = re.match(r"\s*\.(?:include|inc|lib)\s+\"?(\S+?)\"?(?:\s|$)", ln, re.I)
                if m:
                    t = m.group(1)
                    if t.startswith("$PDK_ROOT/sky130A/"):
                        continue
                    if t.startswith("/") or t.startswith("$"):
                        bad.append(f"{rel}: absolute or unknown include {t}")
                    elif not (os.path.isfile(os.path.join(d, t)) or os.path.isfile(os.path.join(ROOT, t))):
                        bad.append(f"{rel}: include target {t} not found")
                elif re.search(r"(?<![\w$.])/(?:home|foss|tmp|workspace|usr|opt)/", ln):
                    bad.append(f"{rel}: absolute path in line: {ln.strip()[:80]}")
if bad:
    print("\n".join(bad[:50]))
    sys.exit(1)
print(f"deck_check: {ndecks} decks, all listed, all include targets resolve")
