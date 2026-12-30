#!/usr/bin/env python3
"""Check that every repository path quoted in the documentation exists.

    python3 tools/check_paths.py [FILE.md ...]     # default: every *.md in the repository (not under results/ raw data)

Checked: `backticked` strings that start with one of the top-level folders (design/, netlists/, rtl/, simulations/,
results/, blocks/, docs/, tools/) (globs * ? and {a,b} braces are
expanded; a trailing ":12" or " line 2" is ignored), and relative markdown links [text](path) (resolved from the file).
Exit 1 and list the missing ones if any path does not exist.
"""
import glob
import itertools
import os
import re
import sys

REPO = os.environ.get("REPO") or os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ROOTS = ("design/", "netlists/", "rtl/", "simulations/", "results/", "blocks/", "docs/", "tools/")


def braces(p):
    parts = re.split(r"(\{[^{}]*\})", p)
    opts = [x[1:-1].split(",") if x.startswith("{") else [x] for x in parts]
    return ["".join(c) for c in itertools.product(*opts)]


def exists(rel, base):
    for q in braces(rel):
        full = os.path.normpath(os.path.join(base, q))
        if any(ch in q for ch in "*?"):
            if not glob.glob(full):
                return False
        elif not os.path.exists(full):
            return False
    return True


def md_files():
    out = []
    for d, dirs, files in os.walk(REPO):
        dirs[:] = [x for x in dirs if x not in (".git", "regr-local", "work", "__pycache__")]
        out += [os.path.join(d, f) for f in files if f.endswith(".md")]
    return sorted(out)


def check(path):
    bad = []
    text = open(path, encoding="utf-8").read()
    for m in re.finditer(r"`([^`\n]+)`", text):
        s = re.sub(r"(:\d+[-\d]*| line \d+)$", "", m.group(1).strip())
        if s.startswith(ROOTS) and " " not in s and "<" not in s:
            if not exists(s, REPO):
                bad.append(s)
    for m in re.finditer(r"\]\(([^)\s#]+)(#[^)]*)?\)", text):
        s = m.group(1)
        if re.match(r"[a-z]+:", s):
            continue
        if not exists(s, os.path.dirname(path)):
            bad.append("link " + s)
    return bad


def main():
    files = sys.argv[1:] or md_files()
    nbad = 0
    for f in files:
        for b in check(f):
            print(f"MISSING  {os.path.relpath(f, REPO)}: {b}")
            nbad += 1
    print(f"{'FAIL' if nbad else 'PASS'}  check_paths: {len(files)} files, {nbad} missing paths")
    sys.exit(1 if nbad else 0)


if __name__ == "__main__":
    main()
