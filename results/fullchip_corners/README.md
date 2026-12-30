# Full chip: function and current at further corners

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [top level](../../blocks/top_level/README.md)

| | |
|---|---|
| What it measures | Function gates and base-mode supply current at corners not in the memory set, including 0.25 MHz base points, plus confirmation runs (power-up, boost-down, capacitor probe, gates d/e with must-fail copies). |
| Corners | ff/85–125 at 0.25 MHz, sf/−40, ss/125, ss_hh/−40; confirmation runs at tt, ss, ff. |
| Limit and status | ≤ 250 µA base ([PWR-01](../../docs/limits_table.md#pwr-01), MET). |
| Headline | base current 121.16 µA at ff (`I3_ffBase_blk.blk.txt`); per-run gates and currents in `corners_summary.txt`. |
| How to rerun | Decks and run command: [`simulations/fullchip_corners/`](../../simulations/fullchip_corners/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/fullchip_corners/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. `ngspice -b ../decks/I3_ffBase_blk.cir` writes `gbc_nom_ota2-ota2_ff125_N16_O0_u0.5_0.9_0.9_-0.9_0.9_-0.9_-0.9.csv`; the base current of the headline (121.16 µA) is read from the supply-current columns of that CSV by a script that is not distributed, and `I3_ffBase_blk.blk.txt` holds the readout to compare. Every full-chip deck is a transient that takes one to several hours. Deck names are the run names of `corners_summary.txt` and `confirm_runs.txt`: `I1_*` boost up at 100 µs and 1 ms, `I2_*` base power-up and boost-down, `I3_*` base blocks and capacitor probe, `I4_*` and `I5_*` base and boost at tt, ss, ff, fs, sf, `I6_*` gates d and e, `I7_*` the 0.25 MHz and further corners. Must-fail decks have `MF` in the name (`I2_ss_basePU_1us_hold1_MF`, `I3_ssBase_deadkeeper_MF`, `I6_ss_gd_noswap_MF`, `I6_tt_gd_noswap_MF`, `I6_ss_ge_noreset_MF`, `I6_tt_ge_noreset_MF`, `I7_ff125_fs025_noreset_MF_g_a1`). Total deck size 2.6 MB. |
| Original run folder(s) | fullchip_corners_2026-12-24, fullchip_confirm_2026-12-24 |

Simulation only, pre-layout.

## Files

- `I1_I2_I3_summaries.json`
- `I3_ffBase_blk.blk.txt`
- `confirm_runs.txt`
- `corners_summary.txt`
- decks: in [`simulations/fullchip_corners/`](../../simulations/fullchip_corners/README.md)
