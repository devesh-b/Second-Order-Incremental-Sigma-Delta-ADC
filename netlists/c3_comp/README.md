# C3 · Comparator (1-bit quantiser)

[← main README](../../README.md) · [limits table](../../docs/limits_table.md) · [glossary](../../docs/glossary.md)

StrongARM latch with a 3.3 V (HV) input pair on the integrator-2 outputs, 1.8 V cross-coupled pairs and precharge, symmetric inverter loads,
a NAND SR latch that holds through precharge, and an output buffer to the digital macro. Strobed by `phiC` from C4.

## Files

| File | What |
|---|---|
| `c3_comp.spice` | SPICE netlist of the `c3_comp` subcircuit (SKY130A devices) |
| schematic | in `design/`: `sch/c3_comp.sch`, `sch_pub/c3_comp.sch`, `sch_pub_stages/c3_comp.sch` (+ `c3_comp_blocks.sch`) |

The netlist is the subcircuit copied unchanged from the top-level netlist of record [`netlists/top/top_record_boost.spice`](../top/top_record_boost.spice) (design of 29 Dec 2026); the first two comment lines name the line range. The schematic is in [`design/`](../../design/README.md).

## Status, simulations, results and how to run

On the block page: [`blocks/03_Comparator/`](../../blocks/03_Comparator/README.md). That page lists every limit of this block with its
measured value and status, every simulation with its figure and result folder, and the commands to run them.
