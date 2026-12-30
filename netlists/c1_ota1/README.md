# C1 · OTA1 (first integrator amplifier)

[← main README](../../README.md) · [limits table](../../docs/limits_table.md) · [glossary](../../docs/glossary.md)

Fully differential folded-cascode OTA with a PMOS `pfet_01v8` input pair on the 3.3 V supply (cascode and protection
devices keep the 1.8 V pair inside its stress limits), switched-capacitor CMFB plus a slow integrating CMFB path, an
optional input chopper, reset clamps to `vocm_rst`, and a boost bank (extra cascode-bias fingers driven by C6 through the
`bkon`/`bkoff` ports since 26 Dec 2026). It is the precision-critical block: its settling sets the in-loop INL.

## Files

| File | What |
|---|---|
| `ota1.spice` | SPICE netlist of the `ota1` subcircuit (SKY130A devices) |
| schematic | in `design/`: `sch/ota1.sch`, `sch_pub/ota1.sch`, `sch_pub_stages/ota1.sch` (+ `ota1_blocks.sch`) |

The netlist is the subcircuit copied unchanged from the top-level netlist of record [`netlists/top/top_record_boost.spice`](../top/top_record_boost.spice) (design of 29 Dec 2026); the first two comment lines name the line range. The schematic is in [`design/`](../../design/README.md).

## Status, simulations, results and how to run

On the block page: [`blocks/01_OTA1/`](../../blocks/01_OTA1/README.md). That page lists every limit of this block with its
measured value and status, every simulation with its figure and result folder, and the commands to run them.
