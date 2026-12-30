# cz · Slot wrapper (byte bus, SPI read port, BIAS_EXT selector)

[← main README](../../README.md) · [limits table](../../docs/limits_table.md) · [glossary](../../docs/glossary.md)

Small cells around the core for a pad-limited test slot: `cz_bus8` (byte-select read of the 16-bit read port), `cz_spi` (read-only SPI target,
mode 0; MISO shares data[0]), and `c6_cz`, the BIAS_EXT selector wrapped around the C6 bias (external bandgap-referenced current instead of the internal master current; its netlist is not in this repository).

## Files

| File | What |
|---|---|
| `cz_bus8.v`, `cz_spi.v` | RTL (this folder) |
| [`rtl/tests/cz_wrapper/tb_cz_bus8.v`](../tests/cz_wrapper/tb_cz_bus8.v) | self-checking bench of `cz_bus8`; prints `TB_PASS` when every check passes |
| `rtl/tests/cz_wrapper/mutants/` | `ref_good.v` (a second correct model, must pass) and two broken copies `mut_swap.v`, `mut_bsel0.v` (must fail) |
| [`rtl/tests/cz_wrapper/tb_cz_spi.v`](../tests/cz_wrapper/tb_cz_spi.v) | self-checking bench of `cz_spi` written from the specification, with two C9 copies as reference (its header comment still says "not yet run"; it has been run, see below) |

Run (Icarus Verilog), from `rtl/tests/cz_wrapper/`; the real RTL and `ref_good.v` must print `TB_PASS`, each mutant must not:

```bash
iverilog -g2012 -o bus8.vvp tb_cz_bus8.v ../../cz_wrapper/cz_bus8.v && vvp bus8.vvp     # repeat with mutants/<file>.v in place of ../../cz_wrapper/cz_bus8.v
```

Run on this repository (29 Dec 2026, Icarus Verilog): the RTL and `ref_good.v` print `TB_PASS` (331177 checks, 0 errors); `mut_swap.v` and `mut_bsel0.v` print `TB_FAIL`. The SPI bench, `iverilog -g2012 -o spi.vvp tb_cz_spi.v ../../cz_wrapper/*.v ../../c9_digital/*.v && vvp spi.vvp`, prints `TB_PASS` (1358346 checks, 0 errors, default seed). The 16 SPI mutants of the block page (`rtl/tests/cz_wrapper/mutants_spi/gen/`) were made by a script that is not distributed here.

## Status, simulations, results and how to run

On the block page: [`blocks/07_Digital/`](../../blocks/07_Digital/README.md). That page lists every limit of this block with its
measured value and status, every simulation with its figure and result folder, and the commands to run them.
