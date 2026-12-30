# Adding a finished simulation

[← tools](README.md) · [blocks](../blocks/README.md) · [results index](../results/README.md) · [simulations](../simulations/README.md)

How a finished run gets into this repository and onto its block page. Nothing here runs a simulation.

1. **Pick the topic folder** `results/<topic>/` (and `simulations/<topic>/` for its decks, same name), named plainly after what is simulated (for example `results/leakage`,
   `results/memory_reset`, `results/ota2_offset_mc`). A rerun of an existing topic goes into the same folder; a new
   topic gets a new folder. No dates in folder names: the date goes in the README and the block page.
2. **Copy only what reproduces and supports the result**:
   - the final SPICE deck(s) (`.cir`, `.sp`, `.spice`; at most one or two example decks of a generated set), not the script that wrote them,
     into `simulations/<topic>/decks/`, with a short `simulations/<topic>/README.md` (run command, deck list, must-fail decks);
   - into `results/<topic>/`: the scored summary or metrics (`*.txt`, `*.json`; many small per-run files are joined into one file with a header per section);
   - the judged verdict of every run, including every must-fail copy;
   - the figure, if a figure is made.

   Do not copy Python or shell scripts, raw waveforms (CSV), launch, queue or scheduler scripts, logs (`*.log`, `*.jsonl`), host dumps,
   intermediate readouts or tuning rounds. No file over 5 MB. No private paths: home directories become `/home/user`.
3. **Write `results/<topic>/README.md`** with: what it measures, corners, how to rerun (a link to `simulations/<topic>/`, the
   output to compare and the corner and option lines of the deck), limit and status (with the limits-table ID), headline number,
   and the list of files.
4. **Check the must-fail copy.** Every new bench family has a deliberately broken copy that must be rejected. Quote no
   number from a run whose broken copy passed; mark the row **BLIND** instead.
5. **Make the figure** in the plot style of the existing figures, write it to `docs/figures/`, and name the data file it
   was drawn from in its footer.
6. **Fill the row** on the block page: replace *planned* in the Simulations table with the result, the figure link,
   the topic folder link and the design date. If the run depends on the switch-and-phase block (04), add "pre-fix,
   refreshed after the fix" until it is re-run on the fixed block.
7. **Update the limits table** only if the run measures a limit row: change the measured value, the status and the
   source, then run `python3 tools/count_status.py docs/limits_table.md --write`.
8. **Add the topic** to the table in [`results/README.md`](../results/README.md).
9. **Run the checks** before committing:

```bash
tools/selfcheck.sh            # all PASS
tools/selfcheck.sh --broken   # all FAIL, as designed
```

Status words are never softened: a run that did not finish is **NO DATA**, not a pass.
