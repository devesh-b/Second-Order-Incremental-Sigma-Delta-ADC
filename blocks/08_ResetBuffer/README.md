# 08 · Reset buffer

[← all blocks](../README.md) · [main README](../../README.md) · [limits table](../../docs/limits_table.md) · source: [`netlists/c10_vocmbuf/`](../../netlists/c10_vocmbuf/README.md)

**Status:** 1 MET · 1 BLIND · 2 NO DATA · design of 29 Dec 2026, pre-layout

## What it is

A two-stage Miller buffer (5 V devices on VAPWR) that drives the reset-only common-mode node `vocm_rst` from the string
tap `vocm` at unity gain: Rz 600 kΩ, Cc 1.5 pF, a 20 pF MIM decap, a power-up hold-off PMOS gated by the bias block,
and a base-mode keeper. The OTA reset clamps and the stage-2 bottom-plate tie dump their charge here instead of on
`vocm`. The A8 switch that shorts OTA1's outputs during reset is a top-level piece of the same netlist (`sd_mod_top_rec` in `netlists/top/top_record_boost.spice`).

## Schematic

<p align="center">
  <a href="../../docs/figures/schematics/c10_reset_buffer.svg"><img src="../../docs/figures/schematics/c10_reset_buffer.png" width="95%" alt="c10 reset buffer schematic"></a><br>
  <em>Reset-level buffer: two-stage Miller amplifier in unity feedback that drives V_OCM,rst from V_OCM. (<a href="../../docs/figures/schematics/c10_reset_buffer.svg">SVG</a>)</em>
</p>

## Headline numbers

| Parameter | Condition | Limit | Measured | Status | Row |
|---|---|---|---|---|---|
| Peak V(vocm_rst), power-up and boost toggles (pre-fix) | ff/125/3.6; toggles at ff/125/3.6 and ss/125/3.0 | ≤ 2.5 V | 2.0925 V (power-up); toggles 2.091 / 2.056 V | **MET** | [RST-22](../../docs/limits_table.md#rst-22) |
| Memory-test must-fail, ±15 / ±20 mV buffer offset (pre-fix) | ss/−40/3.0 base | must be caught | not caught (all within 1 ppm) | **BLIND** | [RST-09](../../docs/limits_table.md#rst-09) |
| Accuracy bound | deviation from each corner's nominal | ≤ 7 mV | not computed; one Monte Carlo sample is 7.5 mV | **NO DATA** | [RST-12](../../docs/limits_table.md#rst-12) |
| Stability | 9 corners, base and boost | PM ≥ 35°, overshoot ≤ 30 % | no result file | **NO DATA** | [RST-23](../../docs/limits_table.md#rst-23) |

Because the memory test does not see a ±10 to ±20 mV buffer offset at ss/−40/3.0 base, the 7 mV bound is not claimed.

## Simulations

The *Bench and mode* column names the bench script and mode each run used. Those benches, the deck generators and the scorers are not distributed in this repository; what each run left (decks where kept, summaries, verdicts) is in its results folder.

| # | Simulation | Bench and mode | Corners | Result | Figure | Data | Date |
|---|---|---|---|---|---|---|---|
| 1 | Peak V(vocm_rst) at power-up (pre-fix) | full chip, power-up scorer | ff/125/3.6, 4- and 2-cycle reset | 2.0925 / 1.9762 V | — | [`pu2_bev_ff125_n4.vocm.txt`](../../results/powerup_stress/pu2_bev_ff125_n4.vocm.txt) | 25 Dec 2026 |
| 2 | Buffer options and loading | block benches | corners | option chosen (two-stage Miller) | — | [`reset_buffer_choice`](../../results/reset_buffer_choice) | 19–22 Dec 2026 |
| 3 | Rz sweep and compensation choice | block bench | corners | Rz 600 kΩ | — | [`reset_buffer_choice`](../../results/reset_buffer_choice) | 21–23 Dec 2026 |
| 4 | Offset Monte Carlo | block bench with mismatch | tt n 200, corners | per-sample offsets | — | [`reset_buffer_offset_mc`](../../results/reset_buffer_offset_mc) | 21–24 Dec 2026 |
| 5 | Keeper options (one option kept for later, not applied) | block bench | corners | per-option results | — | [`reset_buffer_choice`](../../results/reset_buffer_choice) | 22–23 Dec 2026 |
| 6 | Loop stability: phase margin and step overshoot | new AC loop-break and step deck | 9 corners × base/boost, clamps closed | *planned* | *planned* | *planned* | — |

## How to rerun

The block netlist is `netlists/c10_vocmbuf/vocm_rst_buf.spice`; the schematic is `design/sch/vocm_rst_buf.sch`.
The other runs on this page cannot be re-run from this repository: their decks were written by bench scripts that are not distributed here.

## Known limits

- Stability (RST-23) has **no data**; the planned loop-break deck measures it.
- Two memory must-fail checks are **BLIND** (RST-09 here, RST-20b on the top-level page); the accuracy bound is therefore not claimed.
