# RTL (Verilog)

[← main README](../README.md) · [block page 07 Digital](../blocks/07_Digital/README.md)

| Folder | What | README |
|---|---|---|
| `c9_digital/` | C9 digital macro: fs divider, sequencer, decimator, configuration and hold registers, read bus | [README](c9_digital/README.md) |
| `cz_wrapper/` | slot wrapper: byte bus `cz_bus8`, SPI read port `cz_spi` | [README](cz_wrapper/README.md) |
| `tests/cz_wrapper/` | self-checking benches of the wrapper (`tb_cz_bus8.v`, `tb_cz_spi.v`), a second correct model and broken copies that must fail (`mutants/`, `mutants_spi/gen/`) | run commands in [cz_wrapper/README.md](cz_wrapper/README.md) |
| `tests/test_register/` | test register in development (`cz_test.v`, not part of the design) and its bench `tb_cz_test.v` | run command in [`results/test_structures/`](../results/test_structures/README.md) |

All benches run with Icarus Verilog (`iverilog -g2012`). The C9 macro has no bench here (see its README).
