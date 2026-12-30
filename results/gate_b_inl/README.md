# Gate B: in-loop INL with transistor OTAs

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [01 OTA1](../../blocks/01_OTA1/README.md), [top level](../../blocks/top_level/README.md)

| | |
|---|---|
| What it measures | In-loop INL at N 1024 with the transistor-level OTAs inside the tier-1 loop deck, at two or three solver settings (O1, O2, O3). |
| Corners | tt/27/3.3 (both OTAs transistor, x2); fs/125/3.0 (OTA1 transistor, x1). |
| Limit and status | ≤ 1.333 ppm and converged ([OTA-07b](../../docs/limits_table.md#ota-07b) MET; [OTA-07](../../docs/limits_table.md#ota-07) NOT MET). |
| Headline | tt/27/3.3 x2: 0.556 ppm, converged at the third solver point. fs/125/3.0 x1: 0.964 / 0.473 ppm, not converged. The scored values are in the design record; `third_point_completion.txt` holds only the completion lines of the three O3 parts. |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. `run_list.txt` and `run_list_third_point.txt` list every case (configuration, mode, corner, N, solver setting, parts, copy). |
| Original run folder(s) | gateb_2026-12-25 |

Pre-fix (before the C4 update); refreshed after the fix.

Simulation only, pre-layout.

## Files

- `run_list.txt`
- `run_list_third_point.txt`
- `third_point_completion.txt`
