# 02 · OTA2, second integrator amplifier

[← all blocks](../README.md) · [main README](../../README.md) · [limits table](../../docs/limits_table.md) · source: [`netlists/c2_ota2/`](../../netlists/c2_ota2/README.md)

**Status:** 3 MET (2 of them thin) · 1 NO DATA · 1 reported only · design of 29 Dec 2026, pre-layout

## What it is

The second integrator's OTA. It is the OTA1 cell at 9/16 scale with its own sizes and shares OTA1's bias
nets. Its netlist is `netlists/c2_ota2/ota2.spice`.

<p align="center">
  <img src="../../docs/figures/sch_ota1.png" width="70%" alt="OTA cell schematic (OTA1; OTA2 is the same cell with its own sizes)"><br>
  <em>The OTA cell (shown: OTA1). OTA2 is the same topology with its own sizes; its schematic is
  <code>design/sch_pub_stages/ota2.sch</code>.</em>
</p>

## Schematic

<p align="center">
  <a href="../../docs/figures/schematics/ota2_core.svg"><img src="../../docs/figures/schematics/ota2_core.png" width="95%" alt="ota2 core schematic"></a><br>
  <em>OTA2 core: the OTA1 cell with OTA2 sizes and no choppers. Its common-mode feedback is the OTA1 circuit with OTA2 sizes, and its bias nets come from OTA1. (<a href="../../docs/figures/schematics/ota2_core.svg">SVG</a>)</em>
</p>

## Headline numbers

| Parameter | Condition | Limit | Measured | Status | Row |
|---|---|---|---|---|---|
| DC gain, base | 9 PVT corners | A0 ≥ 80 dB | 82.0 dB worst | **MET (thin)** | [OTA-01](../../docs/limits_table.md#ota-01) |
| Table INL, boost, OTA1 + OTA2 | fs/125/3.0 | ≤ 4.0 ppm | 3.82 ppm | **MET (thin)** | [OTA-04](../../docs/limits_table.md#ota-04) |
| Offset, Monte Carlo | n 200 tt, n 50 worst corners | \|μ\| + 3σ ≤ 15 mV | 10.2 mV (tt pooled), 10.7 mV ss/125 boost | **MET** | [OTA-11](../../docs/limits_table.md#ota-11) |
| Gate B boost, both OTAs at transistor level (pre-fix) | fs/125/3.0, 4 MHz | ≤ 5 ppm, converged | 4.103 ppm at one solver setting only | **NO DATA** | [OTA-08](../../docs/limits_table.md#ota-08) |
| Boost gain at 1.4 V | fs/125/3.0 | reported only | 70.5 dB | **NO LIMIT** | [OTA-02](../../docs/limits_table.md#ota-02) |

Gain and table INL are from the block table of 17 Dec 2026; the offset row is dated 21 Nov 2026. The 22 Dec Monte Carlo
below reads 10.2 mV (tt, n 200), 9.5 mV and 8.6 mV, consistent with it. The planned AC re-run refreshes gain.

## Simulations

The *Bench and mode* column names the bench script and mode each run used. Those benches, the deck generators and the scorers are not distributed in this repository; what each run left (decks where kept, summaries, verdicts) is in its results folder.

<p align="center">
  <img src="../../docs/figures/fig_ota2_offset_mc.png" width="80%" alt="OTA2 offset Monte Carlo"><br>
  <em>OTA2 input offset, every Monte Carlo sample, 22 Dec 2026 design. The broken copy (deliberate pair offset) must
  fail and does. Drawn from <code>results/ota2_offset_mc/data/</code>.</em>
</p>

| # | Simulation | Bench and mode | Corners | Result | Figure | Data | Date |
|---|---|---|---|---|---|---|---|
| 1 | Offset Monte Carlo | `c2_bench.py mc` | tt/27/3.3 base n 200, ss/125/3.0 boost n 50, ff/−40/3.6 base n 50 | \|μ\|+3σ 10.2 / 9.5 / 8.6 mV; broken pair-offset copy 30.8 mV, rejected | [fig](../../docs/figures/fig_ota2_offset_mc.png) | [`ota2_offset_mc/data`](../../results/ota2_offset_mc/data) | 22 Dec 2026 |
| 2 | Bench with the integrator reset applied | `c2_bench.py` | per corner | per-run JSON | — | [`ota2_reset_apply`](../../results/ota2_reset_apply) | 22 Dec 2026 |
| 3 | Coupling and isolation study | transient decks T0–T6 | per deck | per-deck outputs | — | [`ota2_coupling`](../../results/ota2_coupling) | 22 Dec 2026 |
| 4 | Settling at 125 °C | transient decks | hot corners | per-run JSON | — | [`ota2_hot_settling`](../../results/ota2_hot_settling) | 22 Dec 2026 |
| 5 | Block refresh: boost limits and leakage | `c2_bench.py` and scripts | per queue | queue, patched bench, scripts (no scored result) | — | design record (not in repo) | 25 Dec 2026 |
| 6 | AC gain, UGF, phase and gain margin, Bode plot | `c2_bench.py opac` | 9 PVT × base/boost | *planned* | *planned* | *planned* | — |


## How to rerun

The block netlist is `netlists/c2_ota2/ota2.spice`; the schematic is `design/sch/ota2.sch`.
The other runs on this page cannot be re-run from this repository: their decks were written by bench scripts that are not distributed here.

## Known limits

- The both-transistor boost gate B (OTA-08) has one solver setting only, so it is **no data**; 4.103 ppm uses 18 % of the margin.
- Gain numbers predate the 24 Dec and 26 Dec changes; the AC re-run is planned.
