# 07 · Digital: decimator, sequencer and read-out

[← all blocks](../README.md) · [main README](../../README.md) · [limits table](../../docs/limits_table.md) · source: [`rtl/c9_digital/`](../../rtl/c9_digital/README.md), [`rtl/cz_wrapper/`](../../rtl/cz_wrapper/README.md)

**Status:** 1 MET · 1 OPEN · 1 NO DATA · 2 RTL only (counted as MODEL ONLY) · design of 29 Dec 2026, RTL and gate level

## What it is

Verilog RTL of the digital section on VDPWR 1.8 V: the fs divider, the sequencer (reset, conversion, chop phase, frame
counter), the second-order decimator (two 32-bit accumulators), a serial configuration register, a hold register with
frame-ready and overrun flags, a read bus, and the power-good hold (2^16 cycles plus 256 cycles of `bias_ok`). Around it,
small wrapper cells for a pad-limited slot: a byte-select read bus, a read-only SPI target, and the BIAS_EXT selector
of the bias block. The host does the final scaling (acc2 + 4·acc1, then normalisation) and the chop demodulation.

A frame is N + 2 clock cycles (N + 4 with the 4-cycle reset option). In the full-chip analog bench the loop logic is
modelled ideally; the real macro is verified here, separately.

## Schematic

<p align="center">
  <a href="../../docs/figures/schematics/c9_digital.svg"><img src="../../docs/figures/schematics/c9_digital.png" width="95%" alt="c9 digital schematic"></a><br>
  <em>Digital macro, block diagram: synchronisers, serial configuration, f_s divider, sequencer, decimator and read bus. (<a href="../../docs/figures/schematics/c9_digital.svg">SVG</a>)</em>
</p>

<p align="center">
  <a href="../../docs/figures/schematics/timing.svg"><img src="../../docs/figures/schematics/timing.png" width="95%" alt="timing schematic"></a><br>
  <em>Timing: (a) clock phases, (b) one conversion slot, (c) the two-accumulator decimator. Delays are drawn enlarged and are not simulation results. (<a href="../../docs/figures/schematics/timing.svg">SVG</a>)</em>
</p>

## Headline numbers

| Parameter | Condition | Limit | Measured | Status | Row |
|---|---|---|---|---|---|
| Function: RTL, golden vectors, gate level with SDF | spec digital sections | config, status word, hold register, read handshake, reset | 500/500 golden frames bit-exact; mutants rejected; gate level 9/9 | **MET** | [DIG-01](../../docs/limits_table.md#dig-01) |
| Max slew at the ss 1.40 V library corner | timing | no excess | a measured excess at this corner; not re-checked on the latest netlist | **OPEN** | [DIG-05](../../docs/limits_table.md#dig-05) |
| Overload flag status[8] | — | own overload flag | flag defined; the detector margin sweep has no result file | **NO DATA** | [DIG-02](../../docs/limits_table.md#dig-02) |
| Byte-select read bus | RTL | function | verified at RTL, mutants rejected | **MODEL ONLY** | [DIG-03](../../docs/limits_table.md#dig-03) |
| SPI read port | RTL, 5 seeds | function; SCLK up to 12 MHz, to be confirmed after layout | 0 errors, 16/16 mutants killed | **MODEL ONLY** | [DIG-04](../../docs/limits_table.md#dig-04) |

"MODEL ONLY" here means RTL simulation only, no gate-level or layout evidence. The hardened macro (GDS) is not in this
repository; neither is its flow configuration.

## Simulations

The *Bench and mode* column names the bench script and mode each run used. Those benches, the deck generators and the scorers are not distributed in this repository; what each run left (decks where kept, summaries, verdicts) is in its results folder.

| # | Simulation | Bench and mode | Scope | Result | Figure | Data | Date |
|---|---|---|---|---|---|---|---|
| 1 | Golden-vector regression against the reference model | `tb/run.sh`, cocotb | 500 frames | bit-exact | — | design record (not in repo) | Dec 2026 |
| 2 | Mutation testing | `tb/mutants.py`, `mut_job.sh` | every mutant | all mutants rejected | — | design record (not in repo) | Dec 2026 |
| 3 | Gate level with SDF | `tb/gl_job.sh` | two gate-level sets | 9/9 and 12/12 pass | — | design record (not in repo) | Dec 2026 |
| 4 | Formal properties and retime equivalence | `tb/formal/` | properties, retime | jobs and results in the design record | — | design record (not in repo) | Dec 2026 |
| 5 | 4-cycle reset option `rl` | RTL and full-chip runs | option on | run records and scored files | — | [`digital_reset_option`](../../results/digital_reset_option) | 22 Dec 2026 |
| 6 | Place-and-route trials of the macro | hardening flow | die 175 × 150 µm trial | trial layouts | — | design record (not in repo; launch records only) | Dec 2026 |
| 7 | Wrapper: SPI and byte bus | `tb_cz_spi.v`, `tb_cz_bus8.v` with mutants | 5 seeds | 0 errors, 16/16 mutants | — | benches in `rtl/tests/cz_wrapper/`; SPI mutant verdicts in the design record (not in repo) | Dec 2026 |
| 8 | Test structures (test register, analog monitor taps, ring oscillator) | RTL and SPICE | in development | not part of `design/` | — | [`test_structures/test_register`](../../results/test_structures/test_register) | 28 Dec 2026 |
| 9 | Frame timing diagram (reset, N cycles, hold, frame-ready, read) from an RTL waveform | `tb/run_cocotb.py` with a VCD | RTL | *planned* | *planned* | *planned* | — |
| 10 | Decimation filter weighting and frequency response (notches at each rate, with chop); accumulator word length against N | behavioural model (not included in this repo) | — | *planned* | *planned* | — | — |

## How to rerun

The RTL is in `rtl/c9_digital/` and `rtl/cz_wrapper/`. Two Verilog benches are kept and run with Icarus Verilog: the byte-bus bench with its mutants ([`rtl/cz_wrapper/`](../../rtl/cz_wrapper/README.md)) and the test-register bench ([`test_structures`](../../results/test_structures/README.md)); both were run on this repository on 29 Dec 2026 (default seed): the RTL passes and the kept broken copies fail. The SPI bench `rtl/tests/cz_wrapper/tb_cz_spi.v` also runs and passes (default seed). The golden-vector, mutation, gate-level, formal and SPI-mutant runs of the table above used cocotb benches, a Python reference model, mutant generators and job scripts that are not distributed in this repository; their outputs are in the design record (not in repo). The recorded outputs of the `rl` reset option (must-fail matrix, mutants, coverage, formal notes) are in [`digital_reset_option`](../../results/digital_reset_option/README.md).

## Known limits

- DIG-05 is **OPEN**: max-slew excess at the slow 1.40 V library corner, not re-checked.
- Equivalence of the RTL and the post-synthesis netlist is still owed.
- The overload flag has no detector margin result file.
