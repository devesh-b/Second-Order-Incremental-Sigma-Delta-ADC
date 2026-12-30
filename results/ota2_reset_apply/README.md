# OTA2 bench with the integrator reset applied

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [02 OTA2](../../blocks/02_OTA2/README.md)

| | |
|---|---|
| What it measures | OTA2 block bench rows after the integrator reset was applied, per corner and per reset-capacitor variant. |
| Corners | per corner, base and boost. |
| Limit and status | OTA2 bench rows (bench script not distributed). |
| Headline | per-run results in `runs.json` (one entry per run, keyed by its original file name). |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. The 40 per-run JSON files were merged into `runs.json` without change; the waveform CSVs were not kept. |
| Original run folder(s) | c2_bench_reset_apply_2026-12-22 |

Simulation only, pre-layout.

## Files

- `runs.json`
