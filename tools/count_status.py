#!/usr/bin/env python3
"""Count the status words in the full table of docs/limits_table.md.

    python3 tools/count_status.py docs/limits_table.md            # print the counts block
    python3 tools/count_status.py docs/limits_table.md --check    # exit 1 if the block in the file is stale
    python3 tools/count_status.py docs/limits_table.md --write    # rewrite the block between the COUNTS markers

The status is the bold cell (**...**) in the 6th of 8 columns of each row of the "Full table".
"""
import collections
import re
import sys

ORDER = ["NOT MET", "OPEN", "BLIND", "PARTIAL", "CLOSED (judging rule)", "NO DATA",
         "MODEL ONLY", "MET (thin)", "MET (N 256 only)", "MET", "NO LIMIT"]


def count(text):
    full = text.split("## Full table", 1)
    if len(full) != 2:
        raise SystemExit("no '## Full table' section")
    c = collections.Counter()
    for ln in full[1].splitlines():
        if not ln.startswith("| ") or ln.startswith("| ID") or ln.startswith("|---"):
            continue
        cells = [x.strip() for x in re.split(r"(?<!\\)\|", ln.strip())[1:-1]]
        if len(cells) != 8:
            raise SystemExit(f"row with {len(cells)} cells, expected 8: {ln[:80]}")
        m = re.fullmatch(r"\*\*(.+)\*\*", cells[5])
        if not m or m.group(1) not in ORDER:
            raise SystemExit(f"unknown status in row {cells[0]}: {cells[5]!r}")
        c[m.group(1)] += 1
    return c


def block(c):
    rows = ["| Status | Rows |", "|---|---|"] + [f"| {k} | {c[k]} |" for k in ORDER if c[k]]
    rows.append(f"| **Total** | **{sum(c.values())}** |")
    return "<!-- COUNTS -->\n" + "\n".join(rows) + "\n<!-- /COUNTS -->"


def main():
    path = sys.argv[1]
    text = open(path, encoding="utf-8").read()
    b = block(count(text))
    if "--write" in sys.argv:
        new = re.sub(r"<!-- COUNTS -->.*?(<!-- /COUNTS -->|$)", lambda m: b, text, count=1, flags=re.S) \
            if "<!-- /COUNTS -->" in text else text.replace("<!-- COUNTS -->", b, 1)
        open(path, "w", encoding="utf-8").write(new)
    elif "--check" in sys.argv:
        if b not in text:
            print("STALE: the counts block in", path, "does not match the table")
            sys.exit(1)
        print("OK counts block matches the table")
    else:
        print(b)


if __name__ == "__main__":
    main()
