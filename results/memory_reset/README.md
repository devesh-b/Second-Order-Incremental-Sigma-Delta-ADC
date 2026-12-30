# Inter-conversion memory (reset) test

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [top level](../../blocks/top_level/README.md)

| | |
|---|---|
| What it measures | Memory of the previous conversion after the reset, in ppm FSR (`mem_pos`, `mem_neg`) with a control pair; solver sets, reset-buffer offsets, must-fail copies, hot N 256 / N 1024 and the reset-release race with the real digital timing. |
| Corners | ss/−40/3.0 boost and base, ff/125/3.6 boost, fs/125/3.6, tt/125/3.0, ff/−40/3.6; N 16, N 256, N 1024. |
| Limit and status | ≤ 1 ppm with control ≤ 3 µV ([RST-04](../../docs/limits_table.md#rst-04) … [RST-20](../../docs/limits_table.md#rst-20); [RST-09](../../docs/limits_table.md#rst-09) BLIND). |
| Headline | valid fail +1.363 ppm at the default solver set (RST-04, closed by judging rule); ±15/20 mV buffer-offset must-fails not seen (BLIND); A8-off copy caught; hot N 256 all within 1 ppm; N 1024 −0.018 / −0.023 ppm. |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. `run_list.txt` lists every case (corner, mode, fs, N, nrst, solver set with its options, buffer-offset copy, must-fail flag). `runs_data.txt` joins the 53 per-run files: the judged verdict of each case (`<case>.final.txt` sections) and the residual readouts (`*.vrss.txt` sections). |
| Original run folder(s) | reset_memory_runs_2026-12-27 |

Pre-fix (before the C4 update). The intermediate readouts (`*.read3.txt`, `*.offsrc.txt`) were not kept; each `*.final.txt` section of `runs_data.txt` is the judged verdict.

Simulation only, pre-layout.

## Files

- `run_list.txt`
- `runs_data.txt`
