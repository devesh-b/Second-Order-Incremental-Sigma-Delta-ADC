# Overload detector run-length sweep

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [top level](../../blocks/top_level/README.md)

| | |
|---|---|
| What it measures | Comparator run lengths and integrator peaks against the input level, N 64, with and without clipping. |
| Corners | N 64, behavioural loop. |
| Limit and status | input for the overload threshold R = 28 ([SYS-02](../../docs/limits_table.md#sys-02), NO DATA). |
| Headline | normal runs stay at or below 21 for |u| ≤ 0.9 in this sweep; see `sweep_N64.txt`. |
| How to rerun | Behavioural sweep; the script is not in this repository. `sweep_N64.txt` is its output. |
| Original run folder(s) | overload_detector_sweep_output.txt |

Simulation only, pre-layout.

## Files

- `sweep_N64.txt`
