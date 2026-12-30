# Comparator sizing studies

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [03 Comparator](../../blocks/03_Comparator/README.md)

| | |
|---|---|
| What it measures | Input-pair width and keeper sizing, compared by Monte Carlo offset. |
| Corners | as in each stats file. |
| Limit and status | offset |μ|+3σ ≤ 60 mV. |
| Headline | chose the W 5.5 µm pair with keepers (`pk55_*`); `pk_*` is the pair+keeper combination it was compared with. |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. The `*_stats_out.txt` and `*_stats.json` files are the sizing tables. |
| Original run folder(s) | c3_sizing_threeway_2026-12-21, c3_pair_keeper_combined_2026-12-20 |

Simulation only, pre-layout.

## Files

- `pk55_stats.json`
- `pk55_stats_out.txt`
- `pk55_sweep_out.txt`
- `pk_asym_out.txt`
- `pk_stats.json`
- `pk_stats_out.txt`
