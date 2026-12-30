# OTA2 coupling and isolation study

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [02 OTA2](../../blocks/02_OTA2/README.md)

| | |
|---|---|
| What it measures | Coupling between the two integrators and through the bias replicas, on decks T0–T6 (pre-patch, patched, replicas off, tighter reltol). |
| Corners | fs/125/3.0, ff/125/3.6, tt/27/3.3, base and boost. |
| Limit and status | coup1 1e-5, coup2 1.4e-4, eps 1.4e-3 base / 6e-4 boost, kick_cm 1e-2 (bench rows). |
| Headline | see `table.txt`; `*` marks a row that rejects against its limit. |
| How to rerun | Decks and run command: [`simulations/ota2_coupling/`](../../simulations/ota2_coupling/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/ota2_coupling/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. `ngspice -b ../decks/T1/opac_ff125_b0.sp` (open-loop AC and DC of OTA2: writes `opac_ff125_b0_ac.csv` and `opac_ff125_b0_dc.csv`, prints the operating point) and `ngspice -b ../decks/T1/tran_ff125_b0.sp` (transient: `tran_ff125_b0_tr.csv`). Deck names are `opac|tran`_`<corner>`_`b0|b1`[_variant]: corner ff125, fs125 or tt27; b0 base clock, b1 boost clock. The folders are the trees of `table.txt`: T0 pre-patch, T1 applied (T1r its repeat), T2 and T3 one replica off, T4 both off, T5 and T6 reset clamps tied back, T0s and T1s tighter reltol. Variants `_cr_off`, `_cr_weak`, `_cr_noiso` and `_kb` are the coupling probes; `_nc_short` is the broken copy (the must-fail entry of the bench). The columns of `table.txt` (coup1, coup2, eps, kick_cm) were reduced from these CSV files by a script that is not distributed; compare `table.txt`. Total deck size 2.1 MB. |
| Original run folder(s) | c2_coupling_isolation_2026-12-22 |

Simulation only, pre-layout.

## Files

- decks: in [`simulations/ota2_coupling/`](../../simulations/ota2_coupling/README.md)
- `table.txt`
