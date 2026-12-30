# Bias block: trim, start-up and power-up detector

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [06 Bias](../../blocks/06_Bias/README.md)

| | |
|---|---|
| What it measures | Trim step, residual and own current per corner; start-up with VAPWR ramps; Monte Carlo trip window of the power-up detector. |
| Corners | 5 MOS corners × −40/27/110 °C × 3.0/3.6 V (trim); tt/27, ss/−40, ff/125 (start-up); corners × 50, tt × 200 (detector). |
| Limit and status | step ≤ 6 %, residual ≤ ±3 % ([BIAS-04](../../docs/limits_table.md#bias-04), MET (thin)); detector trip window ([BIAS-07](../../docs/limits_table.md#bias-07), no limit). |
| Headline | step ≤ 5.99 %, residual ≤ 2.18 %, own current ≤ 6.38 µA at code 4 (`score_c6.txt`); start-up settles in 0.74–8.96 ms, ff/125/3.6 1 ms runs did not finish (`score_c6pu.txt`); detector 12 of 2500 samples above 85 %, worst 0.886 (`f1b_detector_mc_table.txt`). |
| How to rerun | Decks and run command: [`simulations/bias/`](../../simulations/bias/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/bias/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. Trim, from `simulations/bias/`: `ngspice -b ../decks/trim/c6f_tt_27_3.3_none.cir` writes `c6f_tt_27_3.3_none.txt` with the branch currents; step, residual and own current of `score_c6.txt` are reduced from these files by a script that is not distributed. `simulations/bias/decks/trim/c6f_*_none.cir` (named `c6f_<corner>_<T>_<VDD>_none`) are the 30 corners (5 MOS corners, −40/27/110 °C, 3.0/3.6 V) and `c6f_tt_27_3.3_none.cir` (tt/27/3.3); `c6f_tt_27_3.3_hog.cir` and `c6f_tt_27_3.3_trim_open.cir` are the must-fail copies (both rejected). Start-up: `simulations/bias/decks/startup/cz_pw0-1m-tog_*` and `cz_pw0-10m-tog_*` (VAPWR ramp 1 ms and 10 ms) at tt/27, ss/−40, ff/125, each in two variants `_b` and `_z`; `score_c6pu.txt` has the settling times (`cz_pw0-1m-tog_ff_125_3.6_swapsel` is the must-fail copy, rejected; the ff/125/3.6 1 ms run did not finish). The power-up detector Monte Carlo (`f1b_detector_mc_table.txt`) has no deck here. |
| Original run folder(s) | next_sims_2026-12-25, f1b_detector_mc_table.txt |

Simulation only, pre-layout.

## Files

- decks: in [`simulations/bias/`](../../simulations/bias/README.md)
- `f1b_detector_mc_table.txt`
- `score_c6.txt`
- `score_c6pu.txt`
