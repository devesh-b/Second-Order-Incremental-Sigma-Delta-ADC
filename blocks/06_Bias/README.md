# 06 · Bias reference

[← all blocks](../README.md) · [main README](../../README.md) · [limits table](../../docs/limits_table.md) · source: [`netlists/c6_bias/`](../../netlists/c6_bias/README.md)

**Status:** 4 MET (3 of them thin) · 1 CLOSED (judging rule) · 2 NO DATA · 1 reported only · design of 29 Dec 2026, pre-layout

## What it is

A current-mode bandgap-type bias reference (PNP plus high-resistance poly), mirrored to every analog block, with a
3-bit trim (reset code 100), a boost switch (one switched reference leg, all mirrors slaved to it), `bias_ok`, a start-up
circuit, and a power-up detector with a latch that holds the OTA tails off until the bias current is real. It also
drives the OTA1 boost bank. An external bandgap-referenced current can replace the internal master current (BIAS_EXT,
block 07).

<p align="center">
  <img src="../../docs/figures/sch_c6_bias.png" width="85%" alt="Bias reference schematic"><br>
  <em>Bias reference, rendered from <code>design/sch_pub_stages/c6_bias.sch</code>. Stage view:
  <a href="../../docs/figures/sch_c6_bias_blocks.png">sch_c6_bias_blocks.png</a>.</em>
</p>

## Schematic

<p align="center">
  <a href="../../docs/figures/schematics/c6_core.svg"><img src="../../docs/figures/schematics/c6_core.png" width="95%" alt="c6 core schematic"></a><br>
  <em>Bias, bandgap core: current-mode bandgap with a two-stage amplifier that sets the gate voltage V_G. (<a href="../../docs/figures/schematics/c6_core.svg">SVG</a>)</em>
</p>

<p align="center">
  <a href="../../docs/figures/schematics/c6_distribution.svg"><img src="../../docs/figures/schematics/c6_distribution.png" width="95%" alt="c6 distribution schematic"></a><br>
  <em>Bias, trim and distribution: master and trim legs, boost-switched diode, and the port mirrors for the OTA tails, loads and ibn. (<a href="../../docs/figures/schematics/c6_distribution.svg">SVG</a>)</em>
</p>

<p align="center">
  <a href="../../docs/figures/schematics/c6_startup.svg"><img src="../../docs/figures/schematics/c6_startup.png" width="95%" alt="c6 startup schematic"></a><br>
  <em>Bias, start-up and status: core-off flag, pnp-on comparator, start-up kick, bias-valid detector and level shifters. (<a href="../../docs/figures/schematics/c6_startup.svg">SVG</a>)</em>
</p>

## Headline numbers

| Parameter | Condition | Limit | Measured | Status | Row |
|---|---|---|---|---|---|
| Own current | base and boost, judged at gmin ≤ 1e-11 | ≤ 6.5 µA | 6.469 µA (6.528 µA at gmin 1e-10) | **MET (thin)** | [BIAS-01](../../docs/limits_table.md#bias-01) |
| Tempco | ss, 3.0 V, −40…110 °C | \|ΔI/I\| ≤ 3.5 % over −40…125 °C | 3.43 % | **MET (thin)** | [BIAS-02](../../docs/limits_table.md#bias-02) |
| Tempco at 125 °C and ff/fs/sf | — | ≤ 3.5 % | 110 °C runs aborted, no 125 °C point | **NO DATA** | [BIAS-03](../../docs/limits_table.md#bias-03) |
| Trim step; residual; PSRR | 25 corner points | ≤ 6 %; ≤ ±3 %; ≥ 40 dB | 5.99 %; 2.18 %; 40.2 dB (PSRR second-hand) | **MET (thin)** | [BIAS-04](../../docs/limits_table.md#bias-04) |
| Port currents off 27 °C | tt/−40, tt/110 | ±3 % of I_REF, judged at 27 °C | 0.950–0.958 (−40 °C), 0.968–0.976 (110 °C) of I_REF | **CLOSED (judging rule)** | [BIAS-05](../../docs/limits_table.md#bias-05) |
| Start-up | ramps 1 µs–10 ms | settles ±1 % within 4.1 ms | 52 block rows OK; 10 ms full chip not run | **MET** | [BIAS-06](../../docs/limits_table.md#bias-06) |
| Power-up detector trip window | Monte Carlo, 2500 samples | reported only | 12 of 2500 above 85 %, worst 0.886 | **NO LIMIT** | [BIAS-07](../../docs/limits_table.md#bias-07) |
| BIAS_EXT, ff/125 internal mode | six cases | ±3 % tt, ±4 % other | bench did not converge | **NO DATA** | [BIAS-08](../../docs/limits_table.md#bias-08) |

BIAS-05 is closed by judging the ±3 % gate at 27 °C only; the off-27 °C values are unchanged and outside ±3 %.

## Simulations

The *Bench and mode* column names the bench script and mode each run used. Those benches, the deck generators and the scorers are not distributed in this repository; what each run left (decks where kept, summaries, verdicts) is in its results folder.

<p align="center">
  <img src="../../docs/figures/fig_c6_trim.png" width="85%" alt="Bias trim step and residual per corner"><br>
  <em>Trim step (top) and residual after the best trim code (bottom) at 25 corner points, 25 Dec 2026 design. Orange
  corners read REJECT on another bench row (the port current off 27 °C, BIAS-05), not on step or residual.</em>
</p>

| # | Simulation | Bench and mode | Corners | Result | Figure | Data | Date |
|---|---|---|---|---|---|---|---|
| 1 | Trim step, residual and own current per corner | `c6_final.py run` | 5 MOS corners × −40/27/110 °C × 3.0/3.6 V | step ≤ 5.99 %, residual ≤ 2.18 %, own current ≤ 6.38 µA at code 4 | [fig](../../docs/figures/fig_c6_trim.png) | [`score_c6.txt`](../../results/bias/score_c6.txt) | 25 Dec 2026 |
| 2 | Start-up with VAPWR ramps of 1 ms and 10 ms, bias block with the BIAS_EXT wrapper | `c6_startup.py` | tt/27, ss/−40, ff/125 | settles in 0.74–8.96 ms, no stress; the ff/125/3.6 1 ms runs did not finish (no data) | — | [`score_c6pu.txt`](../../results/bias/score_c6pu.txt) | 25 Dec 2026 |
| 3 | Bias currents after a boost toggle | toggle scorer | ff/125/3.6 | all four currents inside ±0.1 % (worst 0.006 %) | [fig](../../docs/figures/wave_boost_toggle_bias.png) | [`ota1_boost_bank`](../../results/ota1_boost_bank) | 26 Dec 2026 |
| 4 | Per-block supply current | full-chip meters | ff/125/3.6 and others | per-block means | [fig](../../docs/figures/fig_supply_current.png) | [`supply_current`](../../results/supply_current) | 22 Dec 2026 |
| 5 | Power-up detector trip window, Monte Carlo | detector deck | corners × 50, tt × 200 | 12 of 2500 samples above 85 %, worst 0.886 | — | [`f1b_detector_mc_table.txt`](../../results/bias/f1b_detector_mc_table.txt) | Dec 2026 |
| 6 | Tempco to 125 °C, and ff/fs/sf | `c6_tempco.py` | ss/tt/ff × −40…125 °C | *planned* | *planned* | *planned* | — |
| 7 | Trim-code sweep figure and PSRR against frequency | `c6_final.py` | tt, worst | *planned* | *planned* | *planned* | — |
| 8 | Port-current Monte Carlo | `c6_final.py` with mismatch | tt n 200, ss/−40 n 50 | *planned* | *planned* | *planned* | — |

## How to rerun

The block netlist is `netlists/c6_bias/c6_bias.spice`; the schematic is `design/sch/c6_bias.sch`.
The other runs on this page cannot be re-run from this repository: their decks were written by bench scripts that are not distributed here.

## Known limits

- The tempco is measured to 110 °C only; the 125 °C end and the ff/fs/sf corners have **no data** (runs aborted before).
- Own current is thin (6.469 against 6.5 µA) and fails by 0.4 % under the tight solver set used for memory runs.
- The PSRR of 40.2 dB is a second-hand figure.
