# Top level · Full-chip netlist of record

[← main README](../../README.md) · [limits table](../../docs/limits_table.md) · [glossary](../../docs/glossary.md)

The full analog chip at transistor level as it was simulated: OTA1, OTA2, C3, every switch at its C4 size driven by the C4 phase
generator, C6, the C10 buffer and the C5/C7 string. In the full-chip runs the C9 loop logic was modelled ideally (bit clock, DAC flop,
reset schedule), with ideal supplies and pads (500 Ω + 5 pF); that bench and the memory judges are not in this repository.

## Files

| File | What |
|---|---|
| `top_record_boost.spice` | netlist of record, boost mode: subcircuits `ota1`, `ota2`, `c3_comp`, `c4_gen`, `c6_bias`, `c5c7_ref`, `vocm_rst_buf` and the chip-level `sd_mod_top_rec` (after the 26 Dec 2026 boost-bank change; used by the runs from 26 Dec on) |
| `top_record_base.spice` | the same in base mode (differs only in the mode comment lines and the `PROV` hash) |

The per-block netlists in `netlists/c*/` are copied unchanged from `top_record_boost.spice`. Runs before 26 Dec 2026 used the
pre-bank netlist in [`results/netlist_record/pre_bank_record/`](../../results/netlist_record/README.md). The xschem export of the
top schematic is [`netlists/xschem_export/sd_mod_top.spice`](../xschem_export/sd_mod_top.spice).

## Status, simulations, results and how to run

On the block page: [`blocks/top_level/`](../../blocks/top_level/README.md). That page lists every limit of this block with its
measured value and status, every simulation with its figure and result folder, and where its deck is kept.
