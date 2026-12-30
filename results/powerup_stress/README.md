# Power-up device stress and reset-buffer peak

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [01 OTA1](../../blocks/01_OTA1/README.md), [08 Reset buffer](../../blocks/08_ResetBuffer/README.md), [top level](../../blocks/top_level/README.md)

| | |
|---|---|
| What it measures | Full-chip power-up (1 µs ramp) plus a boost-up event: device stress of every OTA device and the peak of V(vocm_rst), with 4-cycle (n4) and 2-cycle (n2) reset. |
| Corners | ff/125/3.6, N 16. |
| Limit and status | device ≤ 1.98 V sustained ([OTA-12](../../docs/limits_table.md#ota-12), MET (thin)); V(vocm_rst) ≤ 2.5 V ([RST-22](../../docs/limits_table.md#rst-22), MET). |
| Headline | stress2 ACCEPT, worst 1.798 V; tail ×1.8 broken copy REJECT (`pu2_mustfail_check_stress2.txt`); V(vocm_rst) peak 2.0925 V (n4), 1.9762 V (n2). |
| How to rerun | Decks and run command: [`simulations/powerup_stress/`](../../simulations/powerup_stress/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/powerup_stress/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. `ngspice -b ../decks/pu2_bev_ff125_n4.cir` (ff/125/3.6, boost, N 16, VDPWR ramp; hours) writes `ga_nom_ota2-ota2_ff125_N16_O0_boost.csv`; `simulations/powerup_stress/decks/pu2_bev_ff125_n2.cir` is the second ramp. The worst device stress (1.798 V) and V(vocm_rst) 2.0925 V are read from the CSV by scripts that are not distributed; compare `pu2_bev_ff125_n4.stress2.txt` and `.vocm.txt`. `pu2_mustfail_check_*.txt` are must-fail checks of the scorers on altered readouts; no must-fail deck is kept. |
| Original run folder(s) | next_sims_2026-12-25 |

Pre-fix (before the C4 update).

Simulation only, pre-layout.

## Files

- decks: in [`simulations/powerup_stress/`](../../simulations/powerup_stress/README.md)
- `pu2_bev_ff125_n2.analysis.txt`
- `pu2_bev_ff125_n2.stress2.txt`
- `pu2_bev_ff125_n2.vocm.txt`
- `pu2_bev_ff125_n4.analysis.txt`
- `pu2_bev_ff125_n4.stress2.txt`
- `pu2_bev_ff125_n4.vocm.txt`
- `pu2_mustfail_check_stress2.txt`
- `pu2_mustfail_check_vocm.txt`
