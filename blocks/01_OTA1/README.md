# 01 · OTA1, first integrator amplifier

[← all blocks](../README.md) · [main README](../../README.md) · [limits table](../../docs/limits_table.md) · source: [`netlists/c1_ota1/`](../../netlists/c1_ota1/README.md)

**Status:** 9 MET (5 of them thin) · 1 NOT MET · 2 NO DATA · design of 29 Dec 2026, pre-layout

## What it is

A fully differential folded-cascode OTA with a PMOS input pair on the 3.3 V supply (cascode and protection devices keep
the 1.8 V input pair inside its stress limits), switched-capacitor common-mode feedback plus a slow integrating CMFB path,
an optional input chopper, reset clamps to `vocm_rst`, and a boost bank of extra cascode-bias fingers driven by the bias
block. Its settling sets the in-loop INL, so it is the precision-critical block.

<p align="center">
  <img src="../../docs/figures/sch_ota1.png" width="85%" alt="OTA1 schematic"><br>
  <em>OTA1 schematic, rendered from <code>design/sch_pub_stages/ota1.sch</code>. A labelled-stages view:
  <a href="../../docs/figures/sch_ota1_blocks.png">sch_ota1_blocks.png</a>.</em>
</p>

## Schematic

<p align="center">
  <a href="../../docs/figures/schematics/ota1_core.svg"><img src="../../docs/figures/schematics/ota1_core.png" width="95%" alt="ota1 core schematic"></a><br>
  <em>OTA1 core: folded-cascode amplifier with a PMOS input pair, input and fold choppers, island shunts and output clamps. Common-mode feedback and bias are in the next two figures. (<a href="../../docs/figures/schematics/ota1_core.svg">SVG</a>)</em>
</p>

<p align="center">
  <a href="../../docs/figures/schematics/ota1_cmfb.svg"><img src="../../docs/figures/schematics/ota1_cmfb.png" width="95%" alt="ota1 cmfb schematic"></a><br>
  <em>OTA1 common-mode feedback and start-up: switched-capacitor sense, slow gm-C path, start-up clamps and the reset inverter. (<a href="../../docs/figures/schematics/ota1_cmfb.svg">SVG</a>)</em>
</p>

<p align="center">
  <a href="../../docs/figures/schematics/ota1_bias.svg"><img src="../../docs/figures/schematics/ota1_bias.png" width="95%" alt="ota1 bias schematic"></a><br>
  <em>OTA1 bias network: reference diodes, a replica of the folded branch that sets the cascode biases, and the boost switch. (<a href="../../docs/figures/schematics/ota1_bias.svg">SVG</a>)</em>
</p>

## Headline numbers

Corner notation: process/°C/VAPWR. "Pre-fix" marks results that depend on the switch-and-phase block (04) and are refreshed after its fix.

| Parameter | Condition | Limit | Measured | Status | Row |
|---|---|---|---|---|---|
| DC gain, base | 9 PVT corners | A0 ≥ 80 dB; ≥ 75 dB at \|Vout,diff\| ≤ 1.4 V | 81.8 dB worst (sf/125); A(1.4 V) 79.4 dB worst | **MET (thin)** | [OTA-01](../../docs/limits_table.md#ota-01) |
| GBW / slew floor | 9 corners, base / boost | ≥ 10 / 20 MHz; SR−3σ ≥ 10.3 / 20.6 V/µs | 13.6–21.6 / 26.6–42.1 MHz; SR−3σ 10.81 V/µs | **MET (thin)** | [OTA-09](../../docs/limits_table.md#ota-09) |
| Offset | Monte Carlo n 50 × 9 corners, n 200 tt | 3σ ≤ 9 mV | 8.81 mV (ff/125/3.6) | **MET (thin)** | [OTA-10](../../docs/limits_table.md#ota-10) |
| Sampled thermal noise at the virtual ground | fs/125 boost, worst | ≤ 390 µV rms diff | 241.8 µV | **MET** | [OTA-06](../../docs/limits_table.md#ota-06) |
| Table INL, boost, OTA1 alone | fs/125/3.0 | ≤ 3.7 ppm | 3.64 ppm | **MET (thin)** | [OTA-03](../../docs/limits_table.md#ota-03) |
| Table INL, precision | N 1024 / 4096 | ≤ 5.33 ppm | 0.31–1.01 ppm | **MET** | [OTA-05](../../docs/limits_table.md#ota-05) |
| In-loop INL, gate B x1, precision (pre-fix) | fs/125/3.0, N 1024, 2 MHz | ≤ 1.333 ppm, converged | 0.964 / 0.473 ppm, **not converged** | **NOT MET** | [OTA-07](../../docs/limits_table.md#ota-07) |
| In-loop INL, gate B x2, precision (pre-fix) | tt/27/3.3, N 1024, 2 MHz | ≤ 1.333 ppm, converged | 0.556 ppm, converged at a third solver point | **MET** | [OTA-07b](../../docs/limits_table.md#ota-07b) |
| In-loop INL, gate B x1, fast (pre-fix) | fs/125/3.0, N 1024, 4 MHz | ≤ 5 ppm | 3.679 ppm | **MET** | [SYS-15](../../docs/limits_table.md#sys-15) |
| Device stress, power-up + boost-up (pre-fix) | ff/125/3.6, full chip | ≤ 1.981 V sustained | 1.798 V | **MET (thin)** | [OTA-12](../../docs/limits_table.md#ota-12) |
| Gate B at the ss corners | ss/−40/3.0, ss/125/3.0 | ≤ 1.333 ppm | not run on the current OTA1 | **NO DATA** | [OTA-07c](../../docs/limits_table.md#ota-07c) |
| CMFB, input CM range, β1, Cp_vg2 | block | see row | CMFB start-up met; CM range and Cp_vg2 not tested | **NO DATA** | [OTA-14](../../docs/limits_table.md#ota-14) |

Gate B is the transistor-level OTA run inside the behavioural SC loop and scored by INL; **x1** = OTA1 at transistor
level, **x2** = both OTAs ([glossary](../../docs/glossary.md#verification-terms)). Gain, GBW, slew and table INL come from
the block table of 17 Dec 2026, before the 24 Dec and 26 Dec changes; the AC re-run below refreshes them.

## Simulations

The *Bench and mode* column names the bench script and mode each run used. Those benches, the deck generators and the scorers are not distributed in this repository; what each run left (decks where kept, summaries, verdicts) is in its results folder.

| # | Simulation | Bench and mode | Corners | Result | Figure | Data | Date |
|---|---|---|---|---|---|---|---|
| 1 | DC gain, GBW, PM table | `c1b_opac.py` | 9 PVT × base/boost | in the table above (block table) | — | design record | 17 Dec 2026 |
| 2 | Offset Monte Carlo | `mc_blocks` wrappers | 9 corners × n 50, tt n 200 | 3σ 8.81 mV worst | — | design record (not in repo) | 25 Dec 2026 |
| 3 | Sampled noise at the virtual ground, `.noise` | `c1b_tb7.py` | tt/27/3.3, ss/−40/3.0, ff/125/3.6 × base/boost | 180–211 µV; the bench itself reads REJECT (operating-point lint, two broken copies not caught), so the status uses the 17 Dec value | — | [`ota1_noise/tb7_summary.txt`](../../results/ota1_noise/tb7_summary.txt) | 24 Dec 2026 |
| 4 | Gate B in-loop INL, third solver point (pre-fix) | `c1b_gateb.py`, tier-1 deck | tt/27/3.3 x2; fs/125/3.0 x1 | 0.556 ppm (MET); fs/125/3.0 not converged | — | [`gate_b_inl`](../../results/gate_b_inl) | 25–29 Dec 2026 |
| 5 | Device stress, power-up and boost toggle (pre-fix) | `top_bench.py` stress scorer | ff/125/3.6 | 1.798 V worst; broken tail copy caught | — | [`pu2_bev_ff125_n4.stress2.txt`](../../results/powerup_stress/pu2_bev_ff125_n4.stress2.txt) | 25 Dec 2026 |
| 6 | Boost-bank drive check | bank-toggle scorer | ff/125/3.6 | healthy PASS, stuck-bank copy FAIL | [bias currents after toggle](../../docs/figures/wave_boost_toggle_bias.png) | [`ota1_boost_bank`](../../results/ota1_boost_bank) | 26 Dec 2026 |
| 7 | Input pair with the analog reset open at power-up (pre-fix) | open-reset bench | ff/125/3.6, ss/−40/3.0 | Vds 2.93 V for 1.5 ms at ff/125/3.6 (see block 04, C4-P2) | — | [`ota1_open_isl/judge_out.txt`](../../results/ota1_open_isl/judge_out.txt) | 29 Dec 2026 |
| 8 | AC gain, UGF, phase and gain margin, Bode plot | `c1b_opac.py` | 9 PVT × base/boost | *planned* | *planned* | *planned* | — |
| 9 | CMRR and PSRR against frequency | `c1b_opac.py`, AC on input CM and on VAPWR | 9 PVT, base | *planned* | *planned* | *planned* | — |
| 10 | Noise PSD en(f) and the two failed operating-point decks | `c1b_tb7.py` | tt, ss/−40, ff/125, fs/125 | *planned* | *planned* | *planned* | — |

Every new bench family gets a deliberately broken copy that must be rejected before its numbers are quoted.

## Corners

Block benches run at the 9 PVT corners (tt/27/3.3; ss, ff, sf, fs at −40 and 125 °C with 3.0 or 3.6 V) in base and
boost mode, Monte Carlo at tt (n 200) and per corner (n 50). Gate B runs at the stated points only.

## How to rerun

The block netlist is `netlists/c1_ota1/ota1.spice`; the schematic is `design/sch/ota1.sch`.
Kept decks that run with plain ngspice (the one-line command, the PDK path to edit and the corner and option lines are in each simulations folder README): [`ota1_open_isl`](../../simulations/ota1_open_isl/README.md).
The other runs on this page cannot be re-run from this repository: their decks were written by bench scripts that are not distributed here.

## Known limits

- Gate B at fs/125/3.0 is **NOT MET**: both readings are below 1.333 ppm, but they disagree by more than the tolerance; a converged third point is needed.
- Gate B at the ss corners has **no data** on the current OTA1.
- The tt/27/3.3 gate B result has a caveat: per-part `netlist_ok` flags read False with an empty problem list (not investigated).
- Gain, GBW and slew are from 17 Dec 2026 and thin; the planned AC re-run refreshes them.
- Trial-layout studies of OTA1 (design record, not in repo) are not a sign-off layout.
