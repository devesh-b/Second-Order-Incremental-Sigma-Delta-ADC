# C10 · Reset common-mode buffer (`vocm_rst`)

[← main README](../../README.md) · [limits table](../../docs/limits_table.md) · [glossary](../../docs/glossary.md)

A two-stage Miller buffer (all 5 V devices on VAPWR) that drives the reset-only common-mode node `vocm_rst` from the string tap `vocm`
(unity gain): Rz 600 kΩ, Cc 1.5 pF, a 20 pF MIM decap, a power-up hold-off PMOS gated by the C6 `env` signal, and a base-mode keeper.
The OTA reset clamps and the stage-2 bottom-plate tie dump their charge here instead of on `vocm`. The A8 output short, the b2 tie and the decap are top-level pieces (in `sd_mod_top_rec` of the record netlist).

## Files

| File | What |
|---|---|
| `vocm_rst_buf.spice` | SPICE netlist of the `vocm_rst_buf` subcircuit (SKY130A devices) |
| schematic | in `design/`: `sch/vocm_rst_buf.sch` |

The netlist is the subcircuit copied unchanged from the top-level netlist of record [`netlists/top/top_record_boost.spice`](../top/top_record_boost.spice) (design of 29 Dec 2026); the first two comment lines name the line range. The schematic is in [`design/`](../../design/README.md).

## Status, simulations, results and how to run

On the block page: [`blocks/08_ResetBuffer/`](../../blocks/08_ResetBuffer/README.md). That page lists every limit of this block with its
measured value and status, every simulation with its figure and result folder, and the commands to run them.
