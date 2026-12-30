# Reset buffer offset Monte Carlo

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [08 Reset buffer](../../blocks/08_ResetBuffer/README.md)

| | |
|---|---|
| What it measures | Offset of the reset buffer with mismatch (end value of V(vocm_rst) − V(vocm)). |
| Corners | tt n 100–200, ss, ff, base and boost. |
| Limit and status | bound B = 7 mV ([RST-12](../../docs/limits_table.md#rst-12), NO DATA: not claimed). |
| Headline | `buffer_a/` and `y4/` are the two earlier buffer variants (summaries and per-sample end values). The n 200 run on the current buffer (F1 + Rz 600 kΩ) is not in this repository (scripts not distributed, outputs in the design record). |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. `buffer_a/` and `y4/` hold the summaries and per-sample end values of the two earlier buffer variants. |
| Original run folder(s) | buffer_a_mc_2026-12-21, y4_mc_2026-12-21, mc_n200_f1_rz600_2026-12-24 |

Simulation only, pre-layout.

## Files

- `buffer_a/mc_summary.txt`
- `buffer_a/per_sample_end_mV.json`
- `buffer_a/sens_summary.txt`
- `y4/mc_summary.txt`
- `y4/per_sample_end_mV.json`
- `y4/sens_scan_summary.txt`
