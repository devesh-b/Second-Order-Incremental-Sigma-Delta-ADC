# 04 · Switches and phase generator

[← all blocks](../README.md) · [main README](../../README.md) · [limits table](../../docs/limits_table.md) · source: [`netlists/c4_sw/`](../../netlists/c4_sw/README.md)

**Status:** 4 OPEN · 1 NOT MET · 3 MET · design of 29 Dec 2026, pre-layout. **A fix of this block is in progress**
(down-shifter replacement, `pwrok` detector resize, restated bench rows); results that depend on it are refreshed after the fix.

## What it is

The sizes of every switched-capacitor switch, and the `c4_gen` cell: a non-overlapping phase generator (early and late
sample and integrate phases, true and complement), 1.8 V → 3.3 V level shifters enabled by `pwrok`, 3.3 V → 1.8 V
down-shifters, the VDPWR-good detector `pwrok`, the chopper latch and the comparator strobe. All logic is from the
SKY130 HVL cell library on VAPWR. The input is sampled with bottom-plate sampling on 0.5 pF MIM capacitors; the same
capacitor serves as the 1-bit DAC (VREF+ or VREF− by the bit).

<p align="center">
  <img src="../../docs/figures/sch_c4_gen.png" width="85%" alt="Phase generator schematic"><br>
  <em>Phase generator <code>c4_gen</code>, rendered from <code>design/sch_pub/c4_gen.sch</code>.</em>
</p>

## Schematic

<p align="center">
  <a href="../../docs/figures/schematics/switch_network.svg"><img src="../../docs/figures/schematics/switch_network.png" width="95%" alt="switch network schematic"></a><br>
  <em>Switched-capacitor network at switch level, both halves: input multiplexer, sampling and integration capacitors, both OTAs, comparator and reset shorts. (<a href="../../docs/figures/schematics/switch_network.svg">SVG</a>)</em>
</p>

<p align="center">
  <a href="../../docs/figures/schematics/c4_phase_core.svg"><img src="../../docs/figures/schematics/c4_phase_core.png" width="95%" alt="c4 phase core schematic"></a><br>
  <em>Phase generator, core: supply detector, f_s gating, cross-coupled NAND pair with gap delays, and the early and late phases. The switch and phase block is being reworked, so this figure shows the current design and will change. (<a href="../../docs/figures/schematics/c4_phase_core.svg">SVG</a>)</em>
</p>

<p align="center">
  <a href="../../docs/figures/schematics/c4_phase_gating.svg"><img src="../../docs/figures/schematics/c4_phase_gating.png" width="95%" alt="c4 phase gating schematic"></a><br>
  <em>Phase generator, gating and drivers: level shifters for the control signals, the gated phases and the 13 phase drivers. The switch and phase block is being reworked, so this figure shows the current design and will change. (<a href="../../docs/figures/schematics/c4_phase_gating.svg">SVG</a>)</em>
</p>

<p align="center">
  <a href="../../docs/figures/schematics/c4_chop_strobe_reset.svg"><img src="../../docs/figures/schematics/c4_chop_strobe_reset.png" width="95%" alt="c4 chop strobe reset schematic"></a><br>
  <em>Phase generator, chopper, comparator strobe and reset control: (a) OTA chopper clocks, (b) strobe, (c) island and clamp control. The switch and phase block is being reworked, so this figure shows the current design and will change. (<a href="../../docs/figures/schematics/c4_chop_strobe_reset.svg">SVG</a>)</em>
</p>

## Headline numbers

| Parameter | Condition | Limit | Measured | Status | Row |
|---|---|---|---|---|---|
| Down-shifter device stress | power-up and conversion; tt, ff, sf | ≤ 1.981 V sustained, ≤ 2.2 V for < 1 ns | power-up up to 2.18 V for 208 ns (tt); conversion peaks 2.33–2.42 V | **OPEN** | [C4-P1](../../docs/limits_table.md#c4-p1) |
| `pwrok` against up-shifter valid | VDPWR ramp, 9 corners | reset held until the shifters are valid | asserts 40–90 mV early in all 9 corners | **OPEN** | [C4-P2](../../docs/limits_table.md#c4-p2) |
| Bench rows `eb_min`, `glitch_s`, `r13_pre` | tt/27, 4 MHz | as written | −0.61 ns, 3, −0.14 ns | **OPEN** | [C4-P3a](../../docs/limits_table.md#c4-p3a) |
| Bench rows `safe`, `crowbar` | ramps | ≤ 50 fC per period | 135–185 fC (gate-charge injection) | **OPEN** | [C4-P3b](../../docs/limits_table.md#c4-p3b) |
| Virtual-ground leakage | ff/100/3.6, 0.25 MHz, N 4096 | ≤ 20 pA | **23.41 pA** | **NOT MET** | [VG-01](../../docs/limits_table.md#vg-01) |
| Virtual-ground leakage | ff/125/3.6; at 125 °C the 0.25 MHz mode is limited to N ≤ 256 | ≤ 260 pA | 149.65 pA | **MET** | [VG-02](../../docs/limits_table.md#vg-02) |
| Input switch settling | ss/−40/3.0 | (Ron + 500 Ω + R_src)(5 pF + Cs) ≤ 18.75 ns; Ron ≤ 1.5 kΩ | met at block level (value not read at source) | **MET** | [SW-01](../../docs/limits_table.md#sw-01) |
| Phases | 0.25, 2, 4 MHz, every corner | gap ≤ 0.025/fs; t_half = 0.45/fs | met at block level; a gap = 0.05/fs copy is rejected | **MET** | [CLK-01](../../docs/limits_table.md#clk-01) |

## Simulations

The *Bench and mode* column names the bench script and mode each run used. Those benches, the deck generators and the scorers are not distributed in this repository; what each run left (decks where kept, summaries, verdicts) is in its results folder.

<p align="center">
  <img src="../../docs/figures/fig_vg_leakage.png" width="65%" alt="Virtual-ground leakage against temperature"><br>
  <em>Total switch leakage onto one virtual-ground node, ff corner, VAPWR 3.6 V, 25 Dec 2026 design. At 100 °C it is
  over the 20 pA limit (NOT MET); at 125 °C it is under the 260 pA limit that applies there.</em>
</p>

| # | Simulation | Bench and mode | Corners | Result | Figure | Data | Date |
|---|---|---|---|---|---|---|---|
| 1 | Virtual-ground leakage against temperature | leakage decks + drift scorer | ff/85, 100, 110, 125 °C, 3.6 V | 7.83 / 23.41 / 49.09 / 149.65 pA; N 4096 at 110 °C copy rejected | [fig](../../docs/figures/fig_vg_leakage.png) | [`score_leak.txt`](../../results/leakage/score_leak.txt) | 25 Dec 2026 |
| 2 | Power-up with a VDPWR ramp: when `pwrok` releases the shifters | ramp decks | 9 corners | `pwrok` asserts before the up-shifters are valid (C4-P2) | — | [`c4_vdpwr_ramp`](../../results/c4_vdpwr_ramp) | 28 Dec 2026 |
| 3 | OTA1 with the analog reset open during a VDPWR stall | open-reset bench | ff/125/3.6, ss/−40/3.0 | input pair Vds 2.93 V for 1.5 ms at ff/125/3.6; ss/−40 inconclusive | — | [`ota1_open_isl/judge_out.txt`](../../results/ota1_open_isl/judge_out.txt) | 29 Dec 2026 |
| 4 | Phase-timing deck convergence experiments | `c4_tb.py tim` variants | tt | bench-only variants | — | design record (not in repo) | Dec 2026 |
| 5 | Delay capacitors MIM → MOS | `c4_tb.py` | corners | no scored result kept | — | design record (not in repo) | Dec 2026 |
| 6 | Fix in progress: down-shifter replacement, `pwrok` resize, restated rows | new benches | per plan | *work in progress, not applied to `design/`* | — | [`c4_fix_in_progress`](../../results/c4_fix_in_progress) | 29 Dec 2026 |
| 7 | Sampling switch Ron against input level | `c4_tb.py ron` | 5 MOS corners × −40/27/125 °C | *planned* | *planned* | *planned* | — |
| 8 | Charge injection and pedestal against input level; hold error against edge rate | `c4_tb.py inj`, `inl_sampling.py` | 5 corners, edge 1 and 3 ns | *planned* | *planned* | *planned* | — |
| 9 | Phase gap, width and edge table over the full grid | `c4_tb.py tim` on the fixed block | 5 MOS × 3 T × 3 VAPWR × 3 VDPWR | *planned, after the fix* | — | — | — |
| 10 | Phase-generator Monte Carlo | `tim` deck with mismatch | tt, ss/−40, ff/125 × 50 | *planned, after the fix* | — | — | — |

## How to rerun

The block netlist is `netlists/c4_sw/c4_gen.spice`; the schematic is `design/sch/c4_gen.sch`.
Kept decks that run with plain ngspice (the one-line command, the PDK path to edit and the corner and option lines are in each simulations folder README): [`c4_vdpwr_ramp`](../../simulations/c4_vdpwr_ramp/README.md), [`ota1_open_isl`](../../simulations/ota1_open_isl/README.md).
The other runs on this page cannot be re-run from this repository: their decks were written by bench scripts that are not distributed here.

## Known limits

- Four findings are **OPEN** (C4-P1, C4-P2, C4-P3a, C4-P3b); the fix is in progress and not applied to `design/`.
- Whether the wrong power-up state of C4-P2 is reachable on silicon is unknown (the digital macro at VDPWR 0.6–1.4 V is not modelled); the open-reset bench is idealised (ideal bias, no parasitics, no mismatch).
- Leakage at ff/100/3.6 is **NOT MET** (23.41 against 20 pA) in the 0.25 MHz, N 4096 mode.
- Ron and phase numbers were met at block level but the values were not read at source; the planned Ron and phase tables give them.
