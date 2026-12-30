# Top level: the full modulator

[← all blocks](../README.md) · [main README](../../README.md) · [limits table](../../docs/limits_table.md) · source: [`netlists/top/`](../../netlists/top/README.md), [`design/`](../../design/README.md)

**Status:** 2 NOT MET (current stress case; gate B precision, see block 01) · 2 BLIND must-fails · reset memory MET at the
spot set · no full-chip Monte Carlo · design of 29 Dec 2026, pre-layout. Full-chip results contain the switch-and-phase
block (04) and are **pre-fix, refreshed after the fix**.

## Architecture

<p align="center">
  <a href="../../docs/figures/sigma-delta-schematic.png"><img src="../../docs/figures/sigma-delta-schematic.svg" width="95%" alt="Architecture schematic of the second-order incremental modulator"></a><br>
  <em>Architecture schematic of the second-order incremental modulator: fully differential, switched-capacitor, shared
  sampling capacitor for input and DAC, 1-bit quantiser, on-chip decimator. Simplified: not transistor level; it omits
  the OTA choppers, the early/late bottom-plate sample phases, the common-mode feedback and the bias.
  (<a href="../../docs/figures/sigma-delta-schematic.png">PNG</a>)</em>
</p>

The transistor-level top cell `sd_mod_top` is `design/sch_pub_stages/sd_mod_top.sch` (render:
[sch_top.png](../../docs/figures/sch_top.png)). The simulated netlist is `netlists/top/top_record_boost.spice`; that the schematic is
connection-equivalent to it is **not checked in this repository** (the scripts that checked it are not distributed).

## The full-chip bench

The full-chip bench (a Python script, not distributed in this repository) built and ran the whole analog chip at transistor level: OTA1, OTA2, comparator, every
switch at its size driven by the real phase generator, the bias block, the reset buffer and the reference string. The
digital loop logic was modelled ideally (bit clock, DAC flop, reset schedule); supplies were ideal and the pads
500 Ω + 5 pF. Gates: `smoke`, `a` (start-up), `bc` (DC function and spot INL), `d` (chop pair), `e` (overload).
Its memory check and judge scored the **inter-conversion memory test**: the result after an opposite-sign input
minus the result after a same-sign input, in ppm of full scale, with a control pair that must read under 3 µV for the
run to count. The full-chip decks of these runs are kept in `simulations/memory_rising_edge/decks/`.

## Headline numbers

| Parameter | Condition | Limit | Measured | Status | Row |
|---|---|---|---|---|---|
| Analog current, base | worst corner ff/125/3.6 | ≤ 250 µA | 121.16 µA | **MET** | [PWR-01](../../docs/limits_table.md#pwr-01) |
| Analog current, boost, trim code 4 | ff/125/3.6 | ≤ 250 µA | 236.4 µA | **MET (thin)** | [PWR-02](../../docs/limits_table.md#pwr-02) |
| Analog current, boost, trim code 5 | ff/125/3.6 | ≤ 250 µA | 243.1 µA | **MET (thin)** | [PWR-03](../../docs/limits_table.md#pwr-03) |
| Analog current, boost **stress case** | ff/125/3.6, code 5, + 1 pF wire | ≤ 250 µA; 255 µA stress worst case | **251.7 µA** | **NOT MET** | [PWR-04](../../docs/limits_table.md#pwr-04) |
| Reset memory, spot set | 7 boost corners, N 16; tt N 64 / 128 | ≤ 1 ppm FSR | worst 0.225 ppm | **MET** | [RST-02](../../docs/limits_table.md#rst-02) |
| Reset memory, thinnest corner | fs/125/3.0 boost, N 16 | ≤ 1 ppm | −0.959 ppm | **MET (thin)** | [RST-03](../../docs/limits_table.md#rst-03) |
| Reset memory, hot N 256 | three 125 °C corners | ≤ 1 ppm | within 0.024 ppm | **MET (N 256 only)** | [RST-13](../../docs/limits_table.md#rst-13) |
| Reset memory, default solver set | ss/−40/3.0 boost | ≤ 1 ppm | +1.363 ppm at the default set; passes with the tight set | **CLOSED (judging rule)** | [RST-04](../../docs/limits_table.md#rst-04) |
| Memory must-fail copies | buffer offset ±15/±20 mV; A8 removed at ss/−40/3.3 | must be caught | not caught | **BLIND** ×2 | [RST-09](../../docs/limits_table.md#rst-09), [RST-20b](../../docs/limits_table.md#rst-20b) |
| Integrator-1 residue after reset | 9 boost corners | ≤ 1e-4 | ≤ 0.08e-4 | **MET** | [RST-01](../../docs/limits_table.md#rst-01) |
| Start-up hold | full chip | 2^16 cycles and `bias_ok` | ok rises at 41.8–60.2 µs | **MET** | [SYS-18](../../docs/limits_table.md#sys-18) |
| Gain error (behavioural model, not included in this repo) | ratiometric | ≤ 0.5 % | 71.6 ppm | **MODEL ONLY** | [SYS-12](../../docs/limits_table.md#sys-12) |
| Noise at 15 SPS (behavioural model, not included in this repo) | N 4096, chop | ≤ 2.5 µV rms | 0.94 µV | **MODEL ONLY** | [SYS-05](../../docs/limits_table.md#sys-05) |
| INL, precision (behavioural model, not included in this repo) | N 4096 | ≤ 20 ppm | 3.4 ppm | **MODEL ONLY** | [SYS-08](../../docs/limits_table.md#sys-08) |
| Fast-mode INL at N 64 | 4 MHz boost | ≤ 200 ppm | no gated run | **NO DATA** | [SYS-13](../../docs/limits_table.md#sys-13) |

## Simulations

The *Bench and mode* column names the bench script and mode each run used. Those benches, the deck generators and the scorers are not distributed in this repository; what each run left (decks where kept, summaries, verdicts) is in its results folder.

<p align="center">
  <img src="../../docs/figures/wave_one_conversion_u0p5.png" width="90%" alt="One conversion at u = +0.5"><br>
  <em>One full-chip conversion at u = +0.5, tt/27 °C/3.3 V: reset window, then integrator 1, integrator 2 and the
  comparator bit, cycle by cycle (pre-fix).</em>
</p>

<p align="center">
  <img src="../../docs/figures/fig_memory_runs.png" width="80%" alt="Memory test runs"><br>
  <em>Every scored run of the inter-conversion memory test of 27 Dec 2026, by verdict: valid pass, valid fail (+1.363 ppm,
  default solver set), invalid (not counted), must-fail copy caught, and must-fail copies <b>not</b> caught (blind).</em>
</p>

<p align="center">
  <img src="../../docs/figures/fig_supply_current.png" width="75%" alt="Supply current per block"><br>
  <em>Analog current per block at ff/125 °C/3.6 V, boost (pre-fix). The stress case is 1.7 µA over the 250 µA limit.</em>
</p>

| # | Simulation | Bench and mode | Corners | Result | Figure | Data | Date |
|---|---|---|---|---|---|---|---|
| 1 | One conversion, waveforms | `top_bench.py bc` | tt/27/3.3, N 256 | integrator and bit waveforms | [fig](../../docs/figures/wave_one_conversion_u0p5.png) | design record (raw CSV not kept) | Dec 2026 |
| 2 | Bit streams of three conversions | `top_bench.py bc` | tt/27/3.3 | ones 191 / 242 / 14 of 256 at u = +0.5 / +0.9 / −0.9 | [fig](../../docs/figures/wave_bitstream.png) | design record | Dec 2026 |
| 3 | Code against input, three levels | `top_bench.py bc` | tt/27/3.3, N 16–1024 | gain error about 0.09 %; three points are not an INL measurement | [fig](../../docs/figures/wave_code_vs_input.png) | design record | Dec 2026 |
| 4 | Inter-conversion memory, solver sets, buffer offsets, must-fails, hot N 256 / N 1024, release race | `top_bench.py bc` + `judge.py` | ss/−40, ff/125, fs/125, tt/125 | see the rows above | [fig](../../docs/figures/fig_memory_runs.png) | [`memory_reset`](../../results/memory_reset) | 27 Dec 2026 |
| 5 | Memory and residue on the rising reset edge, spot set | `top_bench.py bc` | 7 corners + VDPWR spots | all within 1 ppm, fs/125/3.0 thin | — | [`memory_rising_edge`](../../results/memory_rising_edge) | 24–25 Dec 2026 |
| 6 | Supply current per block | meters on VAPWR | ff/125/3.6 boost, codes 4 and 5, + 1 pF | 236.4 / 243.1 / 251.7 µA | [fig](../../docs/figures/fig_supply_current.png) | [`supply_current`](../../results/supply_current) | 25 Dec 2026 |
| 7 | Base-mode current and function at further corners | `top_bench.py` | corners incl. 0.25 MHz | 121.16 µA worst | — | [`fullchip_corners`](../../results/fullchip_corners) | 24 Dec 2026 |
| 8 | Power-up device stress and reset-buffer peak | `top_bench.py a` + stress scorer | ff/125/3.6 | 1.798 V worst; 2.0925 V peak | — | [`powerup_stress`](../../results/powerup_stress) | 25 Dec 2026 |
| 9 | In-loop INL with transistor OTAs (gate B) | tier-1 deck + `c1b_gateb.py` | see block 01 | see block 01 | — | [`gate_b_inl`](../../results/gate_b_inl) | 25–29 Dec 2026 |
| 10 | Netlist of record | generators + equivalence self-test (not distributed) | — | recorded then as connection-equivalent; not re-checkable here | — | `netlists/top/`, [`netlist_record`](../../results/netlist_record) | 25–28 Dec 2026 |
| 11 | DC transfer, INL / DNL at N 64, 256, 1024, 4096; quantisation error against N | behavioural model (not included in this repo), with the measured OTA gain tables | tt, fs/125 | *planned* | *planned* | — | — |
| 12 | Shorted-input code histogram, rms noise, effective and noise-free bits against N and fs | behavioural model (not included in this repo) | tt, ss/125 | *planned* | *planned* | — | — |
| 13 | Full-chip DC transfer, 9 levels, N 64 (transfer plot, gain, offset, spot INL) | `top_bench.py bc` | tt/27/3.3 boost | *planned, after the block 04 fix* | — | — | — |
| 14 | Chop-pair offset, overload recovery, VAPWR 3.0 / 3.6, input CM 0.2 / 2.0 V, VREF 1.0 V | `top_bench.py d`, `e`, `bc` | tt (+ ss/−40 for offset) | *planned, after the block 04 fix* | — | — | — |

## Corners

**Block level**: every block bench runs the full set below. **Full chip**: a stated spot set, not the full product.

| Axis | Set |
|---|---|
| Process | tt, ss, ff, sf, fs + combined R+C points ss_hh, ff_ll |
| Temperature | −40, 27, 125 °C; plus 100 °C for the 0.25 MHz / N 4096 mode |
| VAPWR / VDPWR | 3.0, 3.3, 3.6 V / 1.62, 1.8, 1.98 V |
| Clock | 0.25, 2, 4 MHz |

| Full-chip point (process/°C/VAPWR) | What is claimed there |
|---|---|
| tt/27/3.3 | memory (N 64, N 128), residue; base-mode memory at 2 MHz |
| tt/125/3.0, ff/125/3.6, sf/−40/3.0, fs/125/3.0 | memory and residue (fs/125/3.0 thin) |
| ss/−40/3.0, ss/−40/3.3, ss/125/3.0 | residue; memory with the tight solver set only |
| ss/−40/3.6 | memory **not** claimed (no valid reading, RST-24) |
| VDPWR 1.62 / 1.98 V spot points | function only |
| 0.25 MHz, R+C corners, Monte Carlo | no full-chip point |

## How to rerun

The block netlist is `netlists/top/top_record_boost.spice` (netlist of record, all analog blocks); the schematic is `design/sch/sd_mod_top.sch` (xschem export: `netlists/xschem_export/sd_mod_top.spice`).
Kept decks that run with plain ngspice (the one-line command, the PDK path to edit and the corner and option lines are in each simulations folder README): [`memory_rising_edge`](../../simulations/memory_rising_edge/README.md).
The other runs on this page cannot be re-run from this repository: their decks were written by bench scripts that are not distributed here.

## Known limits

- **NOT MET:** the current stress case (251.7 against 250 µA); gate B precision at fs/125/3.0 (block 01); leakage at ff/100 (block 04).
- **BLIND:** two memory must-fail copies are not caught (RST-09, RST-20b).
- No full-chip Monte Carlo, no parasitic extraction; the SKY130 MIM model has no voltage coefficient or bottom-plate parasitic; digital-to-analog substrate coupling is not simulated.
- The digital loop logic in the full-chip bench is ideal; the real macro is verified separately (block 07).
- Most memory claims are for the 4-cycle reset option (`rl` = 1); for the default 2-cycle reset only the base-mode tt/27/3.3 point is valid.
- Noise, CMRR, offset and gain error are from the behavioural model only (not included in this repo).
