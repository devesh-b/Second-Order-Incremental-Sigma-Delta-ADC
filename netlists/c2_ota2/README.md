# C2 · OTA2 (second integrator amplifier)

[← main README](../../README.md) · [limits table](../../docs/limits_table.md) · [glossary](../../docs/glossary.md)

The second integrator's OTA. The same cell as OTA1 at 9/16 scale with its own sizes; it shares OTA1's bias nets.

## Files

| File | What |
|---|---|
| `ota2.spice` | SPICE netlist of the `ota2` subcircuit (SKY130A devices) |
| schematic | in `design/`: `sch/ota2.sch`, `sch_pub/ota2.sch`, `sch_pub_stages/ota2.sch` (+ `ota2_blocks.sch`) |

The netlist is the subcircuit copied unchanged from the top-level netlist of record [`netlists/top/top_record_boost.spice`](../top/top_record_boost.spice) (design of 29 Dec 2026); the first two comment lines name the line range. The schematic is in [`design/`](../../design/README.md).

## Status, simulations, results and how to run

On the block page: [`blocks/02_OTA2/`](../../blocks/02_OTA2/README.md). That page lists every limit of this block with its
measured value and status, every simulation with its figure and result folder, and the commands to run them.
