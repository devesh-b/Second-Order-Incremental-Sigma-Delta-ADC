# OTA2 offset Monte Carlo

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [02 OTA2](../../blocks/02_OTA2/README.md)

| | |
|---|---|
| What it measures | Input offset of OTA2 with device mismatch, plus a broken copy with a larger pair offset. |
| Corners | tt/27/3.3 base n 200, ss/125/3.0 boost n 50, ff/−40/3.6 base n 50. |
| Limit and status | |μ|+3σ bench limit; the broken copy must be rejected. |
| Headline | |μ|+3σ 10.2 / 9.5 / 8.6 mV; broken pair-offset copy 30.8 mV, rejected. |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. `seed_ledger.txt` lists the seeds; one JSON per seed set in `data/` (`*_pair3.json` is the broken copy). Figure: `docs/figures/fig_ota2_offset_mc.png`. |
| Original run folder(s) | c2_mc_6x50_2026-12-22 |

Simulation only, pre-layout.

## Files

- `data/mc_ff-40_b0_s125005.json`
- `data/mc_ss125_b1_s125004.json`
- `data/mc_tt27_b0_s125000.json`
- `data/mc_tt27_b0_s125001.json`
- `data/mc_tt27_b0_s125002.json`
- `data/mc_tt27_b0_s125003.json`
- `data/mc_tt27_b0_s125006_pair3.json`
- `seed_ledger.txt`
