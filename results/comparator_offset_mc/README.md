# Comparator offset Monte Carlo

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [03 Comparator](../../blocks/03_Comparator/README.md)

| | |
|---|---|
| What it measures | Comparator input offset with mismatch over 11 corner groups, a seeded-flow check, and a pooled n 200 run at fs/125/1.62. |
| Corners | 11 corner groups, n 50–200; seeded flow at tt and worst; fs/125/1.62 n 200. |
| Limit and status | |μ|+3σ ≤ 60 mV ([CMP-01](../../docs/limits_table.md#cmp-01), MET (thin)). |
| Headline | worst |μ|+3σ 54.56 mV (fs/125/1.62, n 100); pooled n 300 at fs/125/1.62 50.45 mV; broken copy (mismatch ×6) 103.7 mV, rejected. |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. `fz_stats_out.txt` and `fz_stats.json` are the per-corner statistics. `seeded/`: seed-independence check (`summary.txt`, ACCEPT). `fs125_n200/`: the extra n 200 run (`ci4.json`). Figure: `docs/figures/fig_c3_offset_mc.png`. |
| Original run folder(s) | c3_allcorner_mc_2026-12-21, c3_seeded_2026-12-21, mc_c3_fs125_162_n200_2026-12-20 |

The seeded run's full JSON output (150 kB) was not kept; `seeded/summary.txt` holds its scored rows.

Simulation only, pre-layout.

## Files

- `fs125_n200/ci4.json`
- `fz_stats.json`
- `fz_stats_out.txt`
- `seeded/independence.txt`
- `seeded/summary.txt`
