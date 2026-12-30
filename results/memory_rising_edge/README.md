# Memory and residue on the rising reset edge

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [top level](../../blocks/top_level/README.md)

| | |
|---|---|
| What it measures | The memory test after the reset release was moved to the rising edge, at the spot corners, with must-fail copies (`*_MF`: A8 gating removed, no reset). |
| Corners | R_ (first round), T_ (tight set), U_ (ss/−40 at 3.0/3.3/3.6, sf, tt/125), V*_ (validity reruns), S125_ (ss/125); boost, N 16. |
| Limit and status | ≤ 1 ppm, control ≤ 3 µV ([RST-03](../../docs/limits_table.md#rst-03) MET (thin); [RST-20b](../../docs/limits_table.md#rst-20b) BLIND). |
| Headline | all spot corners within 1 ppm; thinnest fs/125/3.0 −0.959 ppm (`judge_verdicts.txt`, section `T_fsBoost.judge.txt`); the A8-off copy at ss/−40/3.3 reads PASS (`judge_verdicts.txt`, section `U_ssm40_33_noA8_MF.judge.txt`, blind). |
| How to rerun | Decks and run command: [`simulations/memory_rising_edge/`](../../simulations/memory_rising_edge/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/memory_rising_edge/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. `ngspice -b ../decks/T_fsBoost.cir` (the thinnest case, fs/125/3.0, about 3 h) writes `gbc_nom_ota2-ota2_fs125_N16_O0_boost_u0.5_0.9_0.9_-0.9_0.9_-0.9_-0.9.csv`; several decks write a CSV of the same name, so run each deck in its own empty folder. The memory value (−0.959 ppm) is read from the CSV by the judge, which is not distributed; compare `judge_verdicts.txt`, section `T_fsBoost.judge.txt`. Solver options in the decks: `.options method=gear reltol=0.001 chgtol=1e-14 vntol=1e-06 abstol=1e-12 trtol=7`, then `.options gmin=1e-10 itl4=100 reltol=1e-4 cshunt=1e-17`. One deck per judged run (28): `R_*` first round, `T_*` tight set, `U_*` ss/−40 at 3.0/3.3/3.6, sf, tt/125, `V*_*` validity reruns, `S125_*` ss/125, `X_ff_rise_n4_def`. Must-fail decks have `MF` in the name (`*_noreset_MF`: no reset; `*_noA8_MF`: A8 gating removed). Total deck size 1.4 MB. |
| Original run folder(s) | fullchip_rising_edge_2026-12-24, _tight_, _tight2_, _valid_, _valid2_, fullchip_ss125_rising_2026-12-24 |

Six dated run folders merged; the judge verdict and the deck of each run are kept (raw readouts and launch records were dropped).

Simulation only, pre-layout.

## Files

- decks: in [`simulations/memory_rising_edge/`](../../simulations/memory_rising_edge/README.md)
- `judge_verdicts.txt`
- `scores_first_round.txt`
