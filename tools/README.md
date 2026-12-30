# Tools

[← back to the main README](../README.md)

| File | What it does | Needs |
|---|---|---|
| `selfcheck.sh` | Runs all host-side checks below (including the folder-layout rule); `--broken` runs each on a deliberately broken input | bash, Python 3 |
| `check_paths.py` | Every repository path quoted in the documentation (backticked paths and relative links) exists | Python 3 |
| `count_status.py` | Recounts the status words of the limits table and compares them with its counts block (`--write` rewrites the block) | Python 3 |
| `deck_check.py` | Every SPICE deck in `simulations/*/decks/` is listed in its topic README and its `.include` / `.lib` targets resolve (PDK files via `$PDK_ROOT`) | Python 3 |
| `scrub_check.py` | Whole-tree scan (file contents and file names) for process words, private home paths and e-mail addresses | Python 3 |
| [`import_results.md`](import_results.md) | How to add a finished simulation to `results/` and to its block page | — |

## The self-check

```bash
tools/selfcheck.sh            # all host-side checks; prints PASS/FAIL per check, exit 0 only if all pass
tools/selfcheck.sh --broken   # runs each check on a deliberately broken input; every one must FAIL
```

No simulator, container or PDK is needed. The checks, and the broken input each one must reject:

| Check | What it proves | Broken input in `--broken` |
|---|---|---|
| `counts` | The counts block of `docs/limits_table.md` matches the status words of its rows | the table with one status changed and the counts left as they were |
| `paths` | Every repository path quoted in the documentation exists | a document quoting a file that does not exist |
| `scrub` | No process word, home path other than `/home/user`, or e-mail address anywhere in the tree (text files and all file names; binary contents are skipped) | `scrub_check.py --broken`: four small trees with one planted hit each (two process-word samples, a home path, an e-mail address); all four must be caught |
| `netlists` | Every folder in `netlists/` that has a README names a `.spice` netlist, and every netlist it names exists | a copy of the netlist READMEs where the OTA1 README names a netlist that does not exist |
| `decks` | Every deck under `simulations/*/decks/` is listed in its topic README, and each `.include`/`.lib` target is a `$PDK_ROOT` file or exists in the repository | a topic whose deck includes a missing file and whose other deck is not listed |
| `layout` | Each top-level folder holds only its own kind of file: `design/` only `.sch`, `.sym`, `xschemrc` and `README.md`; `netlists/` only `.spice`, `.sp`, `.cir`, `.md`; `rtl/` only `.v`, `.md`; `simulations/` only decks and READMEs; no `.py` or `.sh` outside `tools/` | a copy of the tree (which must pass first) with a stray SPICE netlist planted in `design/` |

## What is not checked

- **Netlist equivalence.** Nothing here checks that the xschem schematics, or the netlists xschem exports from them, are
  connection-equivalent to the block netlists in `netlists/`. The generators and the equivalence and LVS scripts that did
  this are not distributed in this repository.
- **The figures.** The schematic figures in `docs/figures/schematics/` and the result plots in `docs/figures/` were drawn with
  scripts that are not distributed here; nothing here redraws or re-checks them.
- **The numbers.** No simulation is re-run; the summaries and verdicts in `results/` are as the runs wrote them.

The decks read the PDK through the `$PDK_ROOT` placeholder; how to run them is in [`simulations/README.md`](../simulations/README.md).
