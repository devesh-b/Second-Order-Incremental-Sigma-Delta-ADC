# C4 v1.1 fix: work in progress

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [04 Switches and phases](../../blocks/04_Switches_and_Phases/README.md)

**Work in progress. Not final and not applied to `design/`.** Nothing here is cited as evidence for any row of the
limits table; every result in the repository is on the netlist before the C4 v1.1 fix. The fix covers the open C4
findings ([C4-P1 … C4-P3b](../../docs/limits_table.md#open-findings-in-c4-switch-and-phase-block)): down-shifter
replacement, `pwrok` detector resize and restated bench rows. See also the [C4 design notes](../../netlists/c4_sw/README.md).

Only the summary tables are kept (the scripts, prestaged netlist, decks and per-run outputs are not in this repository):

| File | What |
|---|---|
| `c4v11_simple_timbase.txt` | C4 bench `tim` rows of the baseline, per corner (feasibility run) |
| `c4v11_simple_tim.txt` | `tim` rows with the simpler down-shifter variant, per corner |
| `c4v11_shd_tim.txt` | `tim` rows of the second (`shd`) variant, per corner |
| `c4v11_v2.txt` | fresh rerun of baseline and `shd` `tim` rows at sf/−40 and ss/−40, with their measured values |
| `cosim_judge.json` | judged co-simulation of the resized `pwrok` detector with OTA1 |
| `record_patch_check.txt` | check of the record-netlist patch of the fix (PATCH CHECK PASS) |
| `record_patch_check_broken.txt` | the same check on a deliberately broken patch (PATCH CHECK FAIL, as it must) |

Original run folders: c4_reopen_v1_1_2026-12-29, c4_v1_1_prestage_2026-12-29, c4_v1_1_m4_2026-12-29.
