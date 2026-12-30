# Comparator overload gate on the rising reset edge

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [03 Comparator](../../blocks/03_Comparator/README.md)

| | |
|---|---|
| What it measures | Full-chip gate `e` (overload) on the rising reset edge, nominal and a must-fail copy without the reset. |
| Corners | tt/27, boost, N 64. |
| Limit and status | nominal must pass gate e; the no-reset copy must be rejected ([CMP-05](../../docs/limits_table.md#cmp-05), OPEN). |
| Headline | `score.txt`: nominal healthy, pass_e True; the no-reset copy unhealthy, release failures in 8 of 8 conversions. CMP-05 (OPEN) is judged on the design record. |
| How to rerun | Decks and run command: [`simulations/comparator_overload_gate/`](../../simulations/comparator_overload_gate/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/comparator_overload_gate/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. `ngspice -b ../decks/C3C_e_nom_rise.cir` writes `ge_nom_ota2-ota2_tt27_N64_O0_boost.csv`; `simulations/comparator_overload_gate/decks/C3C_e_noreset_rise.cir` is the no-reset copy (the must-fail deck) and writes `ge_noreset_ota2-ota2_tt27_N64_O0_boost.csv`. Both are full-chip transients (N 64, tt/27/3.3, boost) and take hours. The judge that scores the CSV is not distributed; compare `score.txt`: nominal `pass_e True` (x1r max 4.88e-09, x2r max 0.000101 against RES_LIM 1e-04), no-reset copy `pass_e False` with release failing in 8 of 9 conversions. |
| Original run folder(s) | c3c_gate_e_rise_2026-12-25 |

Pre-fix (before the C4 update).

Simulation only, pre-layout.

## Files

- `data/ge_nom_ota2-ota2_tt27_N64_O0_boost.json`
- `data/ge_noreset_ota2-ota2_tt27_N64_O0_boost.json`
- decks: in [`simulations/comparator_overload_gate/`](../../simulations/comparator_overload_gate/README.md)
- `score.txt`
