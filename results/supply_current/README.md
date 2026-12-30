# Analog supply current per block

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [top level](../../blocks/top_level/README.md), [06 Bias](../../blocks/06_Bias/README.md)

| | |
|---|---|
| What it measures | VAPWR current of the full chip split per block by current meters, reset and conversion phases, block mean. |
| Corners | ff/125/3.6 boost, N 16: trim code 4, code 5, code 5 + 1 pF extra wire; per-block split at ff/125, tt and ss boost (22 Dec). |
| Limit and status | ≤ 250 µA block mean ([PWR-02](../../docs/limits_table.md#pwr-02), [PWR-03](../../docs/limits_table.md#pwr-03) MET (thin); [PWR-04](../../docs/limits_table.md#pwr-04) NOT MET). |
| Headline | 236.4 µA (code 4) / 243.1 µA (code 5, `G9a_code5_r2`) / **251.7 µA** (code 5 + 1 pF, `G9b_code5_wire1pF`). The `_r2` rerun of the 1 pF case aborted (timestep too small). |
| How to rerun | Decks and run command: [`simulations/supply_current/`](../../simulations/supply_current/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/supply_current/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. `ngspice -b ../decks/G9a_code5.cir` (ff/125/3.6, boost, N 16) writes `gbc_nom_ota2-ota2_ff125_N16_O0_boost_u0.5_0.9_0.9_-0.9_0.9_-0.9_-0.9.csv`; the block currents are read from the meter columns by a script that is not distributed: compare `G9a_code5.blk.txt` (243.1 µA headline is `G9a_code5_r2`). Decks: `G9c_code4` (trim code 4, 236.4 µA), `G9a_code5` and `G9a_code5_r2` (code 5, 243.1 µA), `G9b_code5_wire1pF` and `G9b_code5_wire1pF_r2` (code 5 plus 1 pF wire, 251.7 µA; the `_r2` rerun aborted). The 22 Dec per-block split (`per_block_2026-12-22/`) has no deck here. |
| Original run folder(s) | next_sims_2026-12-25, blockcurrent_2026-12-22 |

Pre-fix (before the C4 update).

Simulation only, pre-layout.

## Files

- `G9a_code5.blk.txt`
- `G9a_code5_r2.blk.txt`
- `G9b_code5_wire1pF.blk.txt`
- `G9b_code5_wire1pF_r2.blk.txt`
- `G9c_code4.blk.txt`
- decks: in [`simulations/supply_current/`](../../simulations/supply_current/README.md)
- `per_block_2026-12-22/blk_report.txt`
- `per_block_2026-12-22/c6own.txt`
- `per_block_2026-12-22/mustfail_real_ota2_plus20.txt`
