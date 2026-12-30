#!/usr/bin/env python3
"""Scan the whole repository tree for process words, private home paths and e-mail addresses.

    python3 tools/scrub_check.py [ROOT]     scan ROOT (default: this repository); exit 1 on any hit
    python3 tools/scrub_check.py --broken   scan four small trees, each with one planted hit (two process words, a
                                            home path, an e-mail address); exit 1 only if all four are caught,
                                            so tools/selfcheck.sh --broken expects FAIL

Every text file is scanned (binary files are skipped, but every file and folder name is scanned). Nothing is only
reported: a hit anywhere fails the check, in the documentation, the design files and the recorded results alike.
Rules (case-insensitive):
  process  words about how the work was organised rather than about the circuit (also: the snapshot words
           "fre-eze"/"fro-zen", "re-vised", and decision numbers written as "deci-sion D<number>")
  path     a home directory other than the placeholder /home/user
  email    anything shaped like an e-mail address
The word lists below are written with a character class in each word so that this file does not match itself
under a plain grep. ALLOW is the place for a (path, rule) exception.
"""
import os
import re
import sys
import tempfile

RULES = {
    "process": re.compile(
        rb"(?<![a-z])(sub)?a[g]ents?(?![a-z])|co[o]rdinator|de[l]egat|or[g]ani[sz]er|wa[i]v|ru[l]e[ _-]?9(?![0-9])"
        rb"|cl[a]ude|an[t]hropic|(?<![a-z])o[p]us(?![a-z])|so[n]net|(?<![a-z])fa[b]le(?![a-z])"
        rb"|the u[s]er|pending u[s]er|by the u[s]er|u[s]er[ -]decision|u[s]er[ -]approved|me[m]pool"
        rb"|tiny ?ta[p]eout|sa[n]dbox"
        rb"|fre[e]z|fro[z]en|re[v]ised|(?<![a-z])de[c]ision D-?[0-9]",
        re.I),
    "path": re.compile(rb"/ho[m]e/(?!user\b)[a-z0-9_.-]+", re.I),
    "email": re.compile(rb"[a-z0-9._%+-]+@[a-z0-9-]+(\.[a-z0-9-]+)*\.[a-z]{2,}(?![a-z0-9])", re.I),
}
# Cheap substring tests run first (the full regexes are slow on the large numeric files); a rule's regex runs only if
# one of its stems occurs in the lower-cased text. Stems are split the same way as the word lists.
PREFILTER = {
    "process": [b"ag" b"ent", b"coor", b"dele", b"orga", b"wai", b"rul", b"cla" b"ude", b"anth", b"op" b"us", b"son",
                b"fa" b"ble", b"us" b"er", b"memp", b"tape", b"sand",
                b"fre" b"ez", b"fro" b"zen", b"rev" b"ised", b"deci" b"sion"],
    "path": [b"/ho" b"me/"],
    "email": [b"@"],
}
# (path regex, rule) pairs that are allowed. Empty: no exception is needed today.
ALLOW = []
SKIP_DIRS = {".git", "regr-local", "work", "__pycache__", ".pytest_cache"}
SELF = os.path.abspath(__file__)


def scan(root):
    hits, nfiles = [], 0
    for d, dirs, files in os.walk(root):
        dirs[:] = sorted(x for x in dirs if x not in SKIP_DIRS)
        for f in sorted(files):
            p = os.path.join(d, f)
            if os.path.abspath(p) == SELF:
                continue
            rel = os.path.relpath(p, root).replace(os.sep, "/")
            try:
                with open(p, "rb") as fh:
                    raw = fh.read()
            except OSError:
                continue
            texts = [("name", rel.encode())]
            if b"\0" not in raw[:4096]:
                texts.append(("text", raw))
                nfiles += 1
            for where, data in texts:
                low = data.lower()
                for name, rx in RULES.items():
                    if not any(stem in low for stem in PREFILTER[name]):
                        continue
                    m = rx.search(data)
                    if m and not any(re.search(a, rel) and n == name for a, n in ALLOW):
                        ctx = data[max(0, m.start() - 30):m.end() + 30].decode("utf-8", "replace")
                        hits.append(f"{name:8s} {where} {rel}: ...{ctx!r}...")
    return hits, nfiles


def main():
    if "--broken" in sys.argv[1:]:
        planted = {  # built at run time so this file holds no literal sample
            "process": "the minutes say the " + "coordi" + "nator approved it\n",
            "path": "log written in /ho" + "me/alice/run\n",
            "email": "contact: alice" + "@" + "example.org\n",
            "process2": "this is the fro" + "zen design of the first fre" + "eze\n",
        }
        caught = 0
        for rule, text in planted.items():
            with tempfile.TemporaryDirectory() as t:
                os.makedirs(os.path.join(t, "docs"))
                with open(os.path.join(t, "docs", "planted.md"), "w") as fh:
                    fh.write("# A clean line\n" + text)
                hits, _ = scan(t)
            ok = any(h.startswith(rule.rstrip("0123456789")) for h in hits)
            caught += ok
            print(f"{'caught' if ok else 'MISSED'}  planted {rule} hit")
        print(f"{'FAIL' if caught == len(planted) else 'PASS'}  scrub_check --broken: {caught}/{len(planted)} planted hits caught")
        sys.exit(1 if caught == len(planted) else 0)
    root = next((a for a in sys.argv[1:] if not a.startswith("-")), None) or os.environ.get("REPO") \
        or os.path.dirname(os.path.dirname(SELF))
    hits, nfiles = scan(root)
    for h in hits:
        print(h)
    print(f"{'FAIL' if hits else 'PASS'}  scrub_check: {nfiles} text files, {len(hits)} hits")
    sys.exit(1 if hits else 0)


if __name__ == "__main__":
    main()
