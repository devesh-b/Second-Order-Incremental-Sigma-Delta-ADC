# C9 · Digital macro

[← main README](../../README.md) · [limits table](../../docs/limits_table.md) · [glossary](../../docs/glossary.md)

Verilog RTL of the digital section: fs divider, sequencer (reset, conversion, chop phase, frame counter), second-order decimator
(two 32-bit accumulators), serial configuration register, hold register with frame-ready and overrun flags, read bus, and the power-good
hold (2^16 cycles plus 256 cycles of `bias_ok`). The hardened macro (GDS) and the hardening configuration are not in this repository.

## Files

| File | What |
|---|---|
| this folder | `c9_core.v`, `c9_seq.v`, `c9_dec.v`, `c9_cfg.v`, `c9_fsdiv.v`, `c9_rdbus.v`, top `tt_um_sd_adc_c9.v` |

No testbench of this macro is in this repository: it was verified with a Python reference model, cocotb benches, mutants, formal properties and gate-level runs that are not distributed here. Their results are quoted on the block page (from the design record, not in repo); the recorded outputs of the `rl` reset option are in [`results/digital_reset_option/`](../../results/digital_reset_option/README.md).

## Status, simulations, results and how to run

On the block page: [`blocks/07_Digital/`](../../blocks/07_Digital/README.md). That page lists every limit of this block with its
measured value and status, every simulation with its figure and result folder, and the commands to run them.
