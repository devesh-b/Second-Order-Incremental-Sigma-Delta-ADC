# OTA1 with the analog reset open at power-up

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [01 OTA1](../../blocks/01_OTA1/README.md), [04 Switches and phases](../../blocks/04_Switches_and_Phases/README.md)

| | |
|---|---|
| What it measures | Idealised bench: VDPWR stalls, `pwrok` is high too early and the analog reset `isl` opens; device stress on the OTA1 input pair is read. |
| Corners | ff/125/3.6 and ss/−40/3.0, with variants (hold strength, CMFB clock, pull-up, `isl` stuck). |
| Limit and status | device limits Vds/Vgd ≤ 1.98 V sustained ([C4-P2](../../docs/limits_table.md#c4-p2), OPEN). |
| Headline | ff/125/3.6: HARMFUL, pair Vds 2.93 V for 1.50 ms, Vgd 2.38 V for 1.24 ms. ss/−40/3.0: INCONCLUSIVE (Vds 1.977 V at gmin 1e-11, 2.096 V for 0.74 ms at 1e-12). |
| How to rerun | Decks and run command: [`simulations/ota1_open_isl/`](../../simulations/ota1_open_isl/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/ota1_open_isl/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. `ngspice -b ../decks/ff125_on_base.cir` (about 9 s) writes `ff125_on_base.csv` (949 rows); run on 29 Dec 2026 with ngspice 47 it reproduced the original run's CSV byte for byte. The pair Vds and Vgd peaks and their durations are read from that CSV by the judge (not distributed): compare `judge_out.txt`, case `ff125_on_base` (Vds 2.928 V, 1.50 ms). `simulations/ota1_open_isl/decks/ss-40_on_base.cir` is the ss/−40/3.0 case; `_g11` and `_g12` are the same deck with `gmin` 1e-11 and 1e-12. Deck names are `<corner>_<on|off>_<variant>`: corner `ff125` (ff/125/3.6) or `ss-40` (ss/−40/3.0), bias currents on or off, variants base, pullup, islstuck, ph1on, chl85, csvg, cmfbclk, weakhold, stronghold, long, g11, g12, g30. There is no must-fail deck: `mustfail_tightlimit.txt` is the judge's own check with a tightened limit. `runs.txt` lists the runs. |
| Original run folder(s) | open_isl_ota1_2026-12-29 |

Raw waveforms (two CSV files of 72 MB and the per-run CSVs) are not kept; the judged outputs are.

Simulation only, pre-layout.

## Files

- decks: in [`simulations/ota1_open_isl/`](../../simulations/ota1_open_isl/README.md)
- `judge_out.txt`
- `mustfail_tightlimit.txt`
- `runs.txt`
- `summary.json`
