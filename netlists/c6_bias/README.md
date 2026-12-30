# C6 · Bias reference

[← main README](../../README.md) · [limits table](../../docs/limits_table.md) · [glossary](../../docs/glossary.md)

A current-mode bandgap-type bias reference (PNP `pnp_05v5` plus high-resistance poly) mirrored to every analog block, with a 3-bit trim
(reset code 100), a boost switch (one switched reference leg; all mirrors slaved to it), `bias_ok`, a start-up circuit, and a power-up
detector with latch that holds the OTA tail off until the bias current is real. It also drives the OTA1 boost bank (`boost_h`/`boost_b`).

## Files

| File | What |
|---|---|
| `c6_bias.spice` | SPICE netlist of the `c6_bias` subcircuit (SKY130A devices) |
| schematic | in `design/`: `sch/c6_bias.sch`, `sch_pub/c6_bias.sch`, `sch_pub_stages/c6_bias.sch` (+ `c6_bias_blocks.sch`) |

The netlist is the subcircuit copied unchanged from the top-level netlist of record [`netlists/top/top_record_boost.spice`](../top/top_record_boost.spice) (design of 29 Dec 2026); the first two comment lines name the line range. The schematic is in [`design/`](../../design/README.md).

## Status, simulations, results and how to run

On the block page: [`blocks/06_Bias/`](../../blocks/06_Bias/README.md). That page lists every limit of this block with its
measured value and status, every simulation with its figure and result folder, and the commands to run them.
