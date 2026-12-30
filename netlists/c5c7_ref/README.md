# C5/C7 · Common-mode reference string

[← main README](../../README.md) · [limits table](../../docs/limits_table.md) · [glossary](../../docs/glossary.md)

One resistor string of 44 equal high-resistance poly units from VREF+ to ground, with taps for the common-mode levels:
`vscm` 1.024 V (VREF/2), `vicm` 1.210 V, `vocm` 1.489 V, each with a MIM decap of about 1 pF. The string sits on VREF+, not on VAPWR, so the levels are
ratiometric and do not move with the analog supply; its DC load (about 4 µA) is on the reference pin, not in the VAPWR current. No buffer: every load is a gate or a switched-capacitor kick.

## Files

| File | What |
|---|---|
| `c5c7_ref.spice` | SPICE netlist of the `c5c7_ref` subcircuit (SKY130A devices) |
| schematic | in `design/`: `sch/c5c7_ref.sch`, `sch_pub/c5c7_ref.sch` |

The netlist is the subcircuit copied unchanged from the top-level netlist of record [`netlists/top/top_record_boost.spice`](../top/top_record_boost.spice) (design of 29 Dec 2026); the first two comment lines name the line range. The schematic is in [`design/`](../../design/README.md).

## Status, simulations, results and how to run

On the block page: [`blocks/05_References/`](../../blocks/05_References/README.md). That page lists every limit of this block with its
measured value and status, every simulation with its figure and result folder, and the commands to run them.
