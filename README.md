# Second-Order Incremental Sigma-Delta ADC

![Status](https://img.shields.io/badge/status-simulation%20only%2C%20pre--layout-orange)
![Toolchain](https://img.shields.io/badge/toolchain-xschem%20%7C%20ngspice%20%7C%20Verilog-blue)
![PDK](https://img.shields.io/badge/PDK-SKY130-green)
![License](https://img.shields.io/badge/license-Apache--2.0-lightgrey)

**Start here:** [Results](#results-in-one-table) · [Blocks](blocks/README.md) · [Simulations](#simulations-index) ·
[Known limits](#known-limits) · [Limits table](docs/limits_table.md) · [Reproducing](#reproducing) · [Glossary](docs/glossary.md)

## Scope

A fully differential, second-order, 1-bit, switched-capacitor **incremental** ΣΔ ADC for precision DC measurement in
the open SKY130 process, with the decimating accumulators on chip. Its design point is an 18-bit-class ratiometric
converter with a 2.048 V full scale (sensor, bridge and supply measurement). **This repository is a schematic-level
design with simulation results, pre-layout.** The full analog chip is simulated at transistor level at a stated spot
set of corners, the blocks with their benches at the block corner set (with block Monte Carlo), and the digital macro at
RTL and gate level; the gaps are listed under [Known limits](#known-limits).
Nothing has been laid out or built; there is no full-chip Monte Carlo and no parasitic extraction. Every result carries
the date of its design (29 Dec 2026 or earlier).

<p align="center">
  <a href="docs/figures/sigma-delta-schematic.png"><img src="docs/figures/sigma-delta-schematic.svg" width="95%" alt="Architecture schematic of the second-order incremental modulator"></a><br>
  <em>Architecture schematic of the second-order incremental modulator: fully differential, switched-capacitor, shared
  sampling capacitor for input and DAC, 1-bit quantiser, on-chip decimator. Simplified: not transistor level; it omits
  the OTA choppers, the early/late bottom-plate sample phases, the common-mode feedback and the bias.
  (<a href="docs/figures/sigma-delta-schematic.png">PNG</a>)</em>
</p>

### Schematics

Transistor-level figures of every block, drawn from the block netlists, are in
[docs/figures/schematics/](docs/figures/schematics/README.md) and on the block pages. Two of them:

<p align="center">
  <a href="docs/figures/schematics/switch_network.svg"><img src="docs/figures/schematics/switch_network.png" width="95%" alt="Switched-capacitor network at switch level"></a><br>
  <em>Switched-capacitor network at switch level, both halves, with both OTAs and the comparator.</em>
</p>

<p align="center">
  <a href="docs/figures/schematics/ota1_core.svg"><img src="docs/figures/schematics/ota1_core.png" width="95%" alt="OTA1 core schematic"></a><br>
  <em>OTA1 core: folded-cascode amplifier with a PMOS input pair, input and fold choppers and output clamps.</em>
</p>

## How it works

1. **Sample.** VIN+ and VIN− are sampled differentially onto 0.5 pF MIM capacitors (bottom-plate sampling). The input
   switching is designed to reject the common mode over 0…VREF (the input common-mode sweep has no data yet, [SYS-03](docs/limits_table.md#sys-03)).
2. **Integrate twice.** Two switched-capacitor integrators (Cint1 4 pF, Cint2 1 pF) form a CIFB loop with
   c1 = 0.125, c2 = 0.5 and k = 0.5.
3. **Quantise.** A latched comparator gives one bit per clock. The bit selects VREF+ or VREF− on the same sampling
   capacitor (the 1-bit DAC), so the result is the ratio VIN/VREF.
4. **Reset every conversion.** Each conversion resets both integrators, runs N = 64, 256, 1024 or 4096 cycles and
   ends (a frame is N + 2 cycles). The leftover quantisation error falls as 1/N², and an external multiplexer can
   switch channels between conversions.
5. **Chop.** System chopping swaps the input polarity between the two halves of a conversion pair, cancelling offset
   and 1/f noise.
6. **Decimate.** The digital macro holds two 32-bit accumulators, a sequencer, a configuration register and a hold
   register; the host scales the result (acc2 + 4·acc1, then normalisation).

| Mode | fs | N | Output |
|---|---|---|---|
| Precision | 0.25–2 MHz | 4096 | frames averaged to 3.75–240 SPS |
| Fast | 4 MHz, bias boost on | 64 / 256 / 1024 | up to about 60 kSPS frame rate |
| First-order fallback | — | — | second integrator bypassed |

## Results in one table

Corner notation: process/°C/VAPWR. **MET (thin)** = under 10 % margin. *Pre-fix* = measured with the current
switch-and-phase block, which is being fixed; refreshed after the fix. Every row links to the limits table.

| Parameter | Condition | Limit | Measured | Status | Row |
|---|---|---|---|---|---|
| Analog current, base | worst corner ff/125/3.6 | ≤ 250 µA | 121.16 µA | **MET** | [PWR-01](docs/limits_table.md#pwr-01) |
| Analog current, boost stress case (pre-fix) | ff/125/3.6, trim code 5, + 1 pF wire | ≤ 250 µA; 255 µA stress worst case | **251.7 µA** | **NOT MET** | [PWR-04](docs/limits_table.md#pwr-04) |
| In-loop INL, gate B, OTA1 transistor (pre-fix) | fs/125/3.0, N 1024, 2 MHz | ≤ 1.333 ppm, converged | 0.964 / 0.473 ppm, not converged | **NOT MET** | [OTA-07](docs/limits_table.md#ota-07) |
| In-loop INL, gate B, both OTAs (pre-fix) | tt/27/3.3, N 1024, 2 MHz | ≤ 1.333 ppm, converged | 0.556 ppm | **MET** | [OTA-07b](docs/limits_table.md#ota-07b) |
| In-loop INL, fast (pre-fix) | fs/125/3.0, N 1024, 4 MHz | ≤ 5 ppm | 3.679 ppm | **MET** | [SYS-15](docs/limits_table.md#sys-15) |
| Reset memory, spot set (pre-fix) | 7 boost corners, N 16 | ≤ 1 ppm FSR | worst 0.225 ppm; fs/125/3.0 −0.959 ppm (thin) | **MET** | [RST-02](docs/limits_table.md#rst-02), [RST-03](docs/limits_table.md#rst-03) |
| Reset memory must-fail copies (pre-fix) | buffer offset ±15/±20 mV; A8 removed at ss/−40/3.3 | must be caught | not caught | **BLIND** ×2 | [RST-09](docs/limits_table.md#rst-09), [RST-20b](docs/limits_table.md#rst-20b) |
| Virtual-ground leakage | ff/100/3.6, 0.25 MHz, N 4096 | ≤ 20 pA | **23.41 pA** | **NOT MET** | [VG-01](docs/limits_table.md#vg-01) |
| Virtual-ground leakage | ff/125/3.6; 0.25 MHz limited to N ≤ 256 | ≤ 260 pA | 149.65 pA | **MET** | [VG-02](docs/limits_table.md#vg-02) |
| OTA1 offset | Monte Carlo, 9 corners | 3σ ≤ 9 mV | 8.81 mV | **MET (thin)** | [OTA-10](docs/limits_table.md#ota-10) |
| Comparator offset | Monte Carlo, 11 corners | \|μ\| + 3σ ≤ 60 mV | 54.56 mV worst | **MET (thin)** | [CMP-01](docs/limits_table.md#cmp-01) |
| Comparator kickback, recovered (pre-fix) | ss/−40/1.62, 4 MHz | ≤ 0.5 mV | 0.445 mV | **MET** | [CMP-03](docs/limits_table.md#cmp-03) |
| Bias own current | base and boost | ≤ 6.5 µA | 6.469 µA | **MET (thin)** | [BIAS-01](docs/limits_table.md#bias-01) |
| Switch and phase block findings | power-up, device stress, bench rows | — | 4 findings | **OPEN** | [C4-P1…P3b](docs/limits_table.md#open-findings-in-c4-switch-and-phase-block) |
| Noise at 15 SPS, behavioural model (not included in this repo) | N 4096, chop | ≤ 2.5 µV rms | 0.94 µV | **MODEL ONLY** | [SYS-05](docs/limits_table.md#sys-05) |

All 101 limits, failures and gaps first: [`docs/limits_table.md`](docs/limits_table.md) — 3 NOT MET, 6 OPEN, 2 BLIND,
1 PARTIAL, 2 CLOSED (judging rule), 26 NO DATA, 12 MODEL ONLY, 47 MET (13 thin, 1 at N 256 only), 2 reported only.

## Corners

| Axis | Block level (every block bench) | Full chip |
|---|---|---|
| Process | tt, ss, ff, sf, fs + R+C points ss_hh, ff_ll | spot set: tt/27/3.3, tt/125/3.0, ff/125/3.6, sf/−40/3.0, fs/125/3.0, ss/−40/3.0, ss/−40/3.3, ss/125/3.0 |
| Temperature | −40, 27, 125 °C (100 °C for the 0.25 MHz / N 4096 mode) | as listed |
| VAPWR / VDPWR | 3.0, 3.3, 3.6 V / 1.62, 1.8, 1.98 V | VDPWR 1.62 / 1.98 V: function only |
| Clock | 0.25, 2, 4 MHz | 2 MHz base, 4 MHz boost; one 0.25 MHz point |
| Mismatch | Monte Carlo ≥ 200 at tt, ≥ 50 at the worst corners | none |

What is claimed at each full-chip point: [top-level page](blocks/top_level/README.md#corners).

## Architecture and blocks

<p align="center">
  <img src="docs/figures/fig_block_map.png" width="90%" alt="Block map"><br>
  <em>Block map: signal path on the top row, support blocks below; the number is the block page.</em>
</p>

| Page | Block | What it is | Status in short |
|---|---|---|---|
| [01](blocks/01_OTA1/README.md) | OTA1 | Folded-cascode OTA, SC CMFB, boost bank; first integrator | gain, offset, slew MET (thin); gate B precision **NOT MET** |
| [02](blocks/02_OTA2/README.md) | OTA2 | Same cell, own sizes; second integrator | gain MET (thin), offset MET |
| [03](blocks/03_Comparator/README.md) | Comparator | StrongARM latch, SR latch, 1.8 V outputs | offset, decision time, kickback MET; one must-fail **OPEN** |
| [04](blocks/04_Switches_and_Phases/README.md) | Switches and phases | Switch sizes, non-overlap phases, level shifters, `pwrok` | 4 findings **OPEN**, fix in progress; leakage at 100 °C **NOT MET** |
| [05](blocks/05_References/README.md) | References | Resistor string on VREF+ for the common-mode levels | bench checks only |
| [06](blocks/06_Bias/README.md) | Bias | Bandgap-type current reference, 3-bit trim, boost, start-up | MET (thin); 125 °C tempco no data |
| [07](blocks/07_Digital/README.md) | Digital | Decimator, sequencer, read bus, SPI, wrapper | RTL and gate level MET; one slew row **OPEN** |
| [08](blocks/08_ResetBuffer/README.md) | Reset buffer | Miller buffer driving `vocm_rst` | peak MET; stability no data |
| [Top](blocks/top_level/README.md) | Top level | Full-chip bench, memory test, current, start-up | see the results table |

The transistor-level top cell `sd_mod_top` (xschem render: [sch_top.png](docs/figures/sch_top.png)); the simulated netlist is
`netlists/top/top_record_boost.spice`. Their connection equivalence is not checked in this repository ([Known limits](#known-limits)).

## Simulations index

One row per simulation; details, corners and commands on the block page. *Planned* rows are set up and not yet finished.

| Simulation | Block | Figure | Data | Date |
|---|---|---|---|---|
| OTA1 gain, GBW, slew, table INL | [01](blocks/01_OTA1/README.md) | — | design record | 17 Dec 2026 |
| OTA1 offset Monte Carlo | [01](blocks/01_OTA1/README.md) | — | design record | 25 Dec 2026 |
| OTA1 sampled noise (`.noise`) | [01](blocks/01_OTA1/README.md) | — | [ota1_noise](results/ota1_noise) | 24 Dec 2026 |
| Gate B in-loop INL | [01](blocks/01_OTA1/README.md) | — | [gate_b_inl](results/gate_b_inl) | 25–29 Dec 2026 |
| OTA AC / Bode, CMRR, PSRR, noise PSD | [01](blocks/01_OTA1/README.md), [02](blocks/02_OTA2/README.md) | *planned* | *planned* | — |
| OTA2 offset Monte Carlo | [02](blocks/02_OTA2/README.md) | [fig](docs/figures/fig_ota2_offset_mc.png) | [ota2_offset_mc](results/ota2_offset_mc) | 22 Dec 2026 |
| Comparator offset Monte Carlo, all corners | [03](blocks/03_Comparator/README.md) | [fig](docs/figures/fig_c3_offset_mc.png) | [comparator_offset_mc](results/comparator_offset_mc) | 21 Dec 2026 |
| Comparator kickback per corner | [03](blocks/03_Comparator/README.md) | [fig](docs/figures/fig_c3_kickback.png) | [score_kick.txt](results/comparator_kickback/score_kick.txt) | 25 Dec 2026 |
| Comparator delay vs overdrive, noise S-curve, hysteresis | [03](blocks/03_Comparator/README.md) | *planned* | *planned* | — |
| Switch leakage against temperature | [04](blocks/04_Switches_and_Phases/README.md) | [fig](docs/figures/fig_vg_leakage.png) | [score_leak.txt](results/leakage/score_leak.txt) | 25 Dec 2026 |
| Power-up with a VDPWR ramp; OTA1 with the reset open | [04](blocks/04_Switches_and_Phases/README.md) | — | [c4_vdpwr_ramp](results/c4_vdpwr_ramp), [ota1_open_isl](results/ota1_open_isl) | 28–29 Dec 2026 |
| Switch Ron, charge injection, pedestal | [04](blocks/04_Switches_and_Phases/README.md) | *planned* | *planned* | — |
| Phase table and Monte Carlo on the fixed block | [04](blocks/04_Switches_and_Phases/README.md) | *planned, after the fix* | — | — |
| Reference string taps against PVT | [05](blocks/05_References/README.md) | *planned* | *planned* | — |
| Bias trim step and residual per corner | [06](blocks/06_Bias/README.md) | [fig](docs/figures/fig_c6_trim.png) | [score_c6.txt](results/bias/score_c6.txt) | 25 Dec 2026 |
| Bias start-up with ramps | [06](blocks/06_Bias/README.md) | — | [score_c6pu.txt](results/bias/score_c6pu.txt) | 25 Dec 2026 |
| Bias tempco to 125 °C, PSRR(f), port Monte Carlo | [06](blocks/06_Bias/README.md) | *planned* | *planned* | — |
| Digital golden vectors, mutants, gate level | [07](blocks/07_Digital/README.md) | — | design record (not in repo) | Dec 2026 |
| Frame timing diagram; decimation filter response | [07](blocks/07_Digital/README.md) | *planned* | *planned* | — |
| Reset-buffer peak at power-up | [08](blocks/08_ResetBuffer/README.md) | — | [pu2_bev_ff125_n4.vocm.txt](results/powerup_stress/pu2_bev_ff125_n4.vocm.txt) | 25 Dec 2026 |
| Reset-buffer stability (phase margin, overshoot) | [08](blocks/08_ResetBuffer/README.md) | *planned* | *planned* | — |
| One conversion, bit streams, code vs input | [Top](blocks/top_level/README.md) | [fig](docs/figures/wave_one_conversion_u0p5.png) | design record | Dec 2026 |
| Inter-conversion memory test | [Top](blocks/top_level/README.md) | [fig](docs/figures/fig_memory_runs.png) | [memory_reset](results/memory_reset) | 27 Dec 2026 |
| Supply current per block | [Top](blocks/top_level/README.md) | [fig](docs/figures/fig_supply_current.png) | [supply_current](results/supply_current) | 25 Dec 2026 |
| DC transfer, INL/DNL, noise histogram (behavioural model, not included in this repo) | [Top](blocks/top_level/README.md) | *planned* | — | — |
| Full-chip 9-level DC transfer, chop offset, overload, supply and CM points | [Top](blocks/top_level/README.md) | *planned, after the fix* | — | — |

## Repository structure

```
.
├── design/        xschem schematics (.sch) and symbols (.sym) only, plus xschemrc
├── netlists/      SPICE netlists: one per analog block, the full-chip netlist of record, the xschem export of the top
├── rtl/           Verilog of the digital macro and the slot wrapper, with their benches and broken copies
├── simulations/   SPICE decks, one folder per topic, each with its run command
├── results/       documented results, one folder per topic (summaries, verdicts, status, headline number)
├── blocks/        one page per block: status, numbers, list of simulations
├── docs/          limits table, specification, supply and pins, glossary, figures
└── tools/         the self-check scripts
```

Each folder has a README that says what is in it. Topic folders in `simulations/` and `results/` share the same names.

## Reproducing

**1. Self-check (bash and Python 3, no simulator).**

```bash
tools/selfcheck.sh            # status counts, quoted paths, scrub, block netlists, decks, folder layout: all PASS
tools/selfcheck.sh --broken   # each check on a deliberately broken input: all must FAIL
```

**2. Decks with plain ngspice.** Twelve topics keep their decks, in [`simulations/`](simulations/README.md); each topic
README gives the one-line command, for example (SKY130A from open_pdks commit `d56f8a8ea0f9171cbdc5273035907b93f3f3bed7`,
`PDK_ROOT` = the folder that holds `sky130A/`):

```bash
cd simulations/ota1_open_isl
mkdir -p run && cd run && ngspice -b ../decks/ff125_on_base.cir
```

The decks were not re-run from this repository layout. Full-chip decks take hours to a day.

**3. Verilog benches** (Icarus Verilog): the wrapper benches in [`rtl/cz_wrapper/`](rtl/cz_wrapper/README.md) and the test register in
[`rtl/tests/test_register/`](rtl/README.md) (command in [`results/test_structures/`](results/test_structures/README.md)); both were run on this repository and pass; the kept broken copies of the byte-bus and test-register benches fail.

**4. Netlists from the schematics** (xschem and the PDK): the one-line export command is in [`design/README.md`](design/README.md).

The other results cannot be re-run from this repository: their decks were written by Python deck generators and benches that
are not distributed here. Their summaries and verdicts are kept as the runs wrote them.

## Known limits

**Not met (3)**
- [PWR-04](docs/limits_table.md#pwr-04): current, boost stress case, 251.7 µA against 250 µA at ff/125/3.6, trim code 5, + 1 pF wire (stress worst case 255 µA); not re-measured at a tighter solver setting (that run aborted).
- [OTA-07](docs/limits_table.md#ota-07): gate B precision INL at fs/125/3.0, 0.964 / 0.473 ppm at two solver settings, not converged.
- [VG-01](docs/limits_table.md#vg-01): virtual-ground leakage at ff/100/3.6, 23.41 pA against 20 pA.

**Open (6)**
- [C4-P1](docs/limits_table.md#c4-p1) down-shifter overstress; [C4-P2](docs/limits_table.md#c4-p2) `pwrok` asserts before the up-shifters are valid; [C4-P3a](docs/limits_table.md#c4-p3a), [C4-P3b](docs/limits_table.md#c4-p3b) phase-generator bench rows fail as written. A fix of the switch-and-phase block is in progress.
- [CMP-05](docs/limits_table.md#cmp-05): the comparator reset must-fail copy ends INVALID instead of REJECT.
- [DIG-05](docs/limits_table.md#dig-05): digital max-slew excess at the slow 1.40 V library corner.

**Blind must-fails (2):** [RST-09](docs/limits_table.md#rst-09) (±10 to ±20 mV reset-buffer offset not seen, so the 7 mV buffer bound is not claimed) and [RST-20b](docs/limits_table.md#rst-20b) (A8 removed, not caught at ss/−40/3.3).

**Closed by a judging rule, failing numbers kept:** [RST-04](docs/limits_table.md#rst-04) (+1.363 ppm at the default solver set; passes with the tight set) and [BIAS-05](docs/limits_table.md#bias-05) (port currents 0.950–0.958 of I_REF at −40 °C; the ±3 % gate is judged at 27 °C).

**Partial (1):** [RST-07](docs/limits_table.md#rst-07) solver-tolerance sweep: one setting valid, one invalid.

**Gaps:** 26 NO DATA rows and 12 MODEL ONLY rows, all in the [limits table](docs/limits_table.md#full-table). The largest are fast-mode INL at N 64, gate B at the ss corners, VREF below 2.048 V, the input common-mode sweep and the reset-buffer stability.

**Method:** no full-chip Monte Carlo, no parasitic extraction; the MIM model has no voltage coefficient or bottom-plate parasitic; substrate coupling is not simulated; the digital loop in the full-chip bench is ideal; the behavioural model and the layout scripts are not included.

**Not in this repository, so not re-checkable here:** the Python netlist generators, deck generators, benches, scorers and judges, and the digital cocotb benches and reference model. In particular, **netlist equivalence is not checked**: nothing here shows that the xschem schematics (or their exported netlists) are connection-equivalent to the block netlists and the netlist of record that were simulated; the schematic figures were checked against the netlists when drawn, by a script not distributed here.

## Timeline

This design is an entry to Chipalooza #4 (Open Circuit Design, SKY130, Chip Foundry):

| Milestone | Date |
|---|---|
| Schematic and pre-layout simulation review | week of 4 January 2027 |
| Layout and post-layout simulation review | week of 8 February 2027 |
| Final design review | week of 8 March 2027 |
| Tapeout | 19 May 2027 |

## Roadmap

| Step | Before |
|---|---|
| Finish the switch-and-phase block fix; re-run the rows that depend on it (memory, gate B, strobe timing, current, power-up) | schematic review, week of 4 Jan 2027 |
| Fill the planned block simulations; a converged gate B point at fs/125/3.0; current margin at the stress case | schematic review |
| Must-fail copies that are caught at every corner the memory test judges | layout review |
| Layout, DRC/LVS, parasitic extraction and post-layout verification at the same corners | layout review, week of 8 Feb 2027 |
| Integration in the slot and final checks | final review, week of 8 Mar 2027 |
| Silicon: low-noise board with an external 2.048 V reference; noise, INL, offset, CMRR, supply and temperature | after tapeout, 19 May 2027 |

## Licence

Apache License 2.0, see [`LICENSE`](LICENSE).
