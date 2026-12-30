# OTA2 settling at 125 °C

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [02 OTA2](../../blocks/02_OTA2/README.md)

| | |
|---|---|
| What it measures | OTA2 settling and coupling rows on the repaired bench at hot corners, plus broken copies (`M_*`). |
| Corners | tt/27/3.3, ss/125/3.0, fs/125/3.0, ff/125/3.6, base and boost. |
| Limit and status | OTA2 bench rows (eps, kick_cm, coup1, coup2). |
| Headline | see `table.txt`; `*` marks a reject. |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. `table.txt` is the reduced table. |
| Original run folder(s) | ota2_hot_settling_2026-12-22 |

Simulation only, pre-layout.

## Files

- `table.txt`
