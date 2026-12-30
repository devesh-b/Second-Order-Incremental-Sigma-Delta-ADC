# OTA1 boost-bank drive and toggle

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [01 OTA1](../../blocks/01_OTA1/README.md), [06 Bias](../../blocks/06_Bias/README.md)

| | |
|---|---|
| What it measures | After the 26 Dec 2026 boost-bank change: the bias currents settle after a boost toggle, and a copy with the bank stuck is caught. |
| Corners | ff/125/3.6 and ss/125/3.0, boost up and down. |
| Limit and status | bias currents within ±0.1 % after the toggle (bench limit); stuck-bank copy must FAIL. |
| Headline | healthy PASS, all four currents inside ±0.1 % (worst 0.006 %); stuck-bank copy FAIL. |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. `data/*.score_v2.txt` and `data/pair_*.txt` are the scored toggle runs; `data/stuck_bank_check.txt` is the stuck-bank copy verdict; `data/drive_fix_mutants.txt` lists the broken copies of the drive fix and their verdicts. |
| Original run folder(s) | boost_bank_apply_2026-12-26, boost_bank_drive_2026-12-26 |

Simulation only, pre-layout.

## Files

- `data/B3_ff125_36_down.score_v2.txt`
- `data/B3_ff125_36_up.score_v2.txt`
- `data/B3_ss125_30_down.score_v2.txt`
- `data/B3_ss125_30_up.score_v2.txt`
- `data/drive_fix_mutants.txt`
- `data/pair_ff125_36.txt`
- `data/pair_ss125_30.txt`
- `data/scorer_selftest.txt`
- `data/static_spread_timeweighted_RECORD.json`
- `data/stuck_bank_check.txt`
