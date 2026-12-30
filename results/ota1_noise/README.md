# OTA1 sampled noise at the virtual ground

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [01 OTA1](../../blocks/01_OTA1/README.md)

| | |
|---|---|
| What it measures | `.noise` of OTA1 in its sampling configuration, integrated at the virtual ground, base and boost. |
| Corners | tt/27/3.3, ss/−40/3.0, ff/125/3.6, base (b) and boost (f) columns; one broken copy at fs/125/3.0. |
| Limit and status | ≤ 390 µV rms differential ([OTA-06](../../docs/limits_table.md#ota-06), MET, judged on the 17 Dec value). |
| Headline | 180–211 µV thermal at the virtual ground in `tb7_summary.txt`. The bench itself reads REJECT (operating-point lint, two broken copies not caught), so the limits table keeps the earlier value. |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. One JSON per corner in `data/`, `tb7_mut.json` is the broken copy; `data/opdev_dev_*.txt` are the device operating-point dumps. |
| Original run folder(s) | noise_fullchip_2026-12-24 |

Simulation only, pre-layout.

## Files

- `data/opdev_dev_fs.txt`
- `data/opdev_dev_tt.txt`
- `data/tb7_ff_125_3p6.json`
- `data/tb7_fs_125_3p0_opdev_rerun.json`
- `data/tb7_mut.json`
- `data/tb7_ss_m40_3p0.json`
- `data/tb7_tt_27_3p3.json`
- `data/tb7_tt_27_3p3_opdev_rerun.json`
- `tb7_summary.txt`
