# 03 · Comparator, 1-bit quantiser

[← all blocks](../README.md) · [main README](../../README.md) · [limits table](../../docs/limits_table.md) · source: [`netlists/c3_comp/`](../../netlists/c3_comp/README.md)

**Status:** 3 MET (1 of them thin) · 1 OPEN · 1 MODEL ONLY · design of 29 Dec 2026, pre-layout

## What it is

A StrongARM latch with a 3.3 V input pair on the integrator-2 outputs, 1.8 V cross-coupled pairs and precharge,
symmetric inverter loads, a NAND SR latch that holds the decision through precharge, and an output buffer to the digital
macro. It is strobed by `phiC` from the phase generator (block 04).

<p align="center">
  <img src="../../docs/figures/sch_c3_comp.png" width="85%" alt="Comparator schematic"><br>
  <em>Comparator schematic, rendered from <code>design/sch_pub_stages/c3_comp.sch</code>. Stage view:
  <a href="../../docs/figures/sch_c3_comp_blocks.png">sch_c3_comp_blocks.png</a>.</em>
</p>

## Schematic

<p align="center">
  <a href="../../docs/figures/schematics/c3_comparator.svg"><img src="../../docs/figures/schematics/c3_comparator.png" width="95%" alt="c3 comparator schematic"></a><br>
  <em>Comparator: StrongARM latch with 5 V input pair and cascodes, keepers and buffers, followed by a NAND set-reset latch. (<a href="../../docs/figures/schematics/c3_comparator.svg">SVG</a>)</em>
</p>

## Headline numbers

| Parameter | Condition | Limit | Measured | Status | Row |
|---|---|---|---|---|---|
| Offset, Monte Carlo | 11 corners, n 50–200; fs/125/1.62 pooled n 300 | \|μ\| + 3σ ≤ 60 mV | 54.56 mV worst group (fs/125/1.62, n 100); 50.45 mV pooled n 300 | **MET (thin)** | [CMP-01](../../docs/limits_table.md#cmp-01) |
| Decision time | \|Vin\| ≥ 1 mV, worst corner | < 68 ns at 2 MHz, < 34 ns at 4 MHz | met at block level (value not read at source) | **MET** | [CMP-02](../../docs/limits_table.md#cmp-02) |
| Kickback on integrator 2 (pre-fix) | ss/−40/1.62, 4 MHz, R 5 %, C 1 % asymmetry | ≤ 5 mV peak; ≤ 0.5 mV recovered | 1.818 mV / 0.445 mV | **MET** | [CMP-03](../../docs/limits_table.md#cmp-03) |
| Chop residue, single bit | N 1024 / 4096 | ≤ 1 ppm | 0.74 / 0.055 ppm, behavioural model (not included in this repo) | **MODEL ONLY** | [CMP-04](../../docs/limits_table.md#cmp-04) |
| Reset must-fail copy | broken copy without reset | must REJECT | ends INVALID instead of REJECT, so the test does not tell this fault apart | **OPEN** | [CMP-05](../../docs/limits_table.md#cmp-05) |

The offset numbers are read from `results/comparator_offset_mc/fz_stats_out.txt`; the worst group has 9.1 % margin.

## Simulations

The *Bench and mode* column names the bench script and mode each run used. Those benches, the deck generators and the scorers are not distributed in this repository; what each run left (decks where kept, summaries, verdicts) is in its results folder.

<p align="center">
  <img src="../../docs/figures/fig_c3_offset_mc.png" width="85%" alt="Comparator offset per corner"><br>
  <em>Comparator offset, Monte Carlo per corner group (label: process, temperature, VDPWR × 100), 21 Dec 2026 design.
  The broken copy (mismatch × 6) must fail and does (103.7 mV).</em>
</p>

<p align="center">
  <img src="../../docs/figures/fig_c3_kickback.png" width="85%" alt="Comparator kickback per corner"><br>
  <em>Kickback on the integrator-2 outputs per corner deck, 25 Dec 2026 design (pre-fix). The limit names the
  ss/−40/1.62 case (0.445 mV recovered). Four +125 °C decks recover to 0.508–0.552 mV, over 0.5 mV; they are reported,
  not counted, because the limit names the ss/−40 case.</em>
</p>

| # | Simulation | Bench and mode | Corners | Result | Figure | Data | Date |
|---|---|---|---|---|---|---|---|
| 1 | Offset Monte Carlo, all corners | `c3_tb.py` Monte Carlo | 11 corner groups + broken copy | worst \|μ\|+3σ 54.56 mV; broken copy 103.7 mV (rejected) | [fig](../../docs/figures/fig_c3_offset_mc.png) | [`comparator_offset_mc/fz_stats_out.txt`](../../results/comparator_offset_mc/fz_stats_out.txt) | 21 Dec 2026 |
| 2 | Offset, seeded flow | `c3_tb.py` | tt, worst | ACCEPT | — | [`comparator_offset_mc/seeded`](../../results/comparator_offset_mc/seeded) | 21 Dec 2026 |
| 3 | Offset at fs/125/1.62, n 200 | `c3_tb.py` | fs/125/1.62 | per-sample offsets | — | [`comparator_offset_mc/fs125_n200`](../../results/comparator_offset_mc/fs125_n200) | 20 Dec 2026 |
| 4 | Sizing studies (pair width, keepers, outliers) | `c3_tb.py` variants | as listed in each folder | chose W 5.5 µm pair with keepers | — | [`comparator_sizing`](../../results/comparator_sizing) | 20–21 Dec 2026 |
| 5 | Kickback per corner (pre-fix) | full-chip kickback decks | 9 decks + must-fail | 1.818 / 0.445 mV at the gate case; 4 hot decks over | [fig](../../docs/figures/fig_c3_kickback.png) | [`score_kick.txt`](../../results/comparator_kickback/score_kick.txt) | 25 Dec 2026 |
| 6 | Overload gate on the rising reset edge (pre-fix) | `top_bench.py e` | spot corners | per-run judge files | — | [`comparator_overload_gate`](../../results/comparator_overload_gate) | 25 Dec 2026 |
| 7 | Decision delay against overdrive (1 µV … 300 mV) | `c3_tb.py`, new `od` family; strobe edge from the existing phase-generator measurement | tt, ss/125, ss/−40, ff/125, fs/−40 | *planned* | *planned* | *planned* | — |
| 8 | Comparator noise, transient-noise S-curve (P(1) against Vin) | `c3_tb.py`, new `snoise` family | same | *planned* | *planned* | *planned* | — |
| 9 | Hysteresis / memory (previous decision ±300 mV, then ±δ) | `c3_tb.py`, new `hyst` family | same | *planned* | *planned* | *planned* | — |
| 10 | Strobe placement with the fixed phase generator | `c3_tb.py` with the new phase timing | worst corner | *planned, after the block 04 fix* | — | — | — |

## How to rerun

The block netlist is `netlists/c3_comp/c3_comp.spice`; the schematic is `design/sch/c3_comp.sch`.
The other runs on this page cannot be re-run from this repository: their decks were written by bench scripts that are not distributed here.

## Known limits

- CMP-05 is **OPEN**: the copy without reset ends INVALID (no converged result) instead of REJECT.
- Kickback recovery margin is 11 % at the gate case; at 6 % resistor asymmetry it is 0.523 mV, over the limit. Four +125 °C decks read over.
- The decision time value was not read at source; the planned overdrive sweep gives the curve.
- Comparator noise is assumed 5 mV rms in the behavioural model; the planned S-curve measures it.
