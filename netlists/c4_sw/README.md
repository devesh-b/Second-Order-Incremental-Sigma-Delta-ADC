# C4 · Switches and phase generator

[← main README](../../README.md) · [limits table](../../docs/limits_table.md) · [glossary](../../docs/glossary.md)

The switch sizes of every switched-capacitor switch, and the `c4_gen` cell: non-overlapping phase generator (early/late sample and integrate
phases, true and complement), 1.8 V → 3.3 V level shifters (`lsbuflv2hv_clkiso_hlkg_3`, enabled by `pwrok`), 3.3 V → 1.8 V down-shifters
(`lsbufhv2lv_1`), the VDPWR-good detector `pwrok`, the chopper latch and the comparator strobe. All logic is in the SKY130 HVL cell library on VAPWR.

**This block has four open findings** (see its block page). A fix (down-shifter replacement, `pwrok` detector resize,
restated bench rows) is **work in progress** in `results/c4_fix_in_progress/` (summary tables only).
None of it is applied to this folder: the files here are the current design.

## Files

| File | What |
|---|---|
| `c4_gen.spice` | SPICE netlist of the `c4_gen` subcircuit (SKY130A devices) |
| schematic | in `design/`: `sch/c4_gen.sch`, `sch_pub/c4_gen.sch` |

The netlist is the subcircuit copied unchanged from the top-level netlist of record [`netlists/top/top_record_boost.spice`](../top/top_record_boost.spice) (design of 29 Dec 2026); the first two comment lines name the line range. The schematic is in [`design/`](../../design/README.md).

## Status, simulations, results and how to run

On the block page: [`blocks/04_Switches_and_Phases/`](../../blocks/04_Switches_and_Phases/README.md). That page lists every limit of this block with its
measured value and status, every simulation with its figure and result folder, and the commands to run them.
