# Design (xschem schematics)

[← main README](../README.md) · [netlists](../netlists/README.md) · [RTL](../rtl/README.md) · [figures](../docs/figures/README.md) · [glossary](../docs/glossary.md)

This folder holds only the xschem schematics (`.sch`) and symbols (`.sym`) of every analog cell and of the top, plus the
xschem configuration `xschemrc` (design of 29 Dec 2026). They were generated from the same Python netlist generators as the
block netlists (generators not distributed in this repository). The simulated SPICE netlists are in
[`netlists/`](../netlists/README.md), the Verilog in [`rtl/`](../rtl/README.md); status and results of each block are on its
page in [`blocks/`](../blocks/README.md).

## What is where

| Folder / file | What |
|---|---|
| `sch/` | Plain schematics of every cell (`ota1`, `ota2`, `c3_comp`, `c4_gen`, `c5c7_ref`, `c6_bias`, `vocm_rst_buf`), the MIM capacitor cells and the top (`sd_mod_top.sch`); HVL cell symbols in `sch/cells/` |
| `sch_pub/` | Readable schematics of the cells: `ota1`, `ota2`, `c3_comp`, `c4_gen`, `c5c7_ref`, `c6_bias` (+ `.sym`). `sch_pub/ota1` was drawn before the 26 Dec 2026 boost-bank change and has no `bkon`/`bkoff` ports; `sch/ota1` and `sch_pub_stages/ota1` have them |
| `sch_pub_stages/` | The same cells drawn stage by stage, plus `*_blocks.sch` block views and the top `sd_mod_top.sch` |
| `sch_pub_stages/sd_mod_top_lib/` | Cell symbols used by the top schematic |
| `xschemrc` | xschem configuration (SKY130A symbol paths from the PDK, plus `sch/`) |

| Block | Schematic | Netlist |
|---|---|---|
| C1 OTA1 | `sch/ota1.sch` | [`netlists/c1_ota1/`](../netlists/c1_ota1/README.md) |
| C2 OTA2 | `sch/ota2.sch` | [`netlists/c2_ota2/`](../netlists/c2_ota2/README.md) |
| C3 comparator | `sch/c3_comp.sch` | [`netlists/c3_comp/`](../netlists/c3_comp/README.md) |
| C4 switches and phases (**a fix of this block is in progress, not applied here**) | `sch/c4_gen.sch` | [`netlists/c4_sw/`](../netlists/c4_sw/README.md) |
| C5/C7 common-mode reference string | `sch/c5c7_ref.sch` | [`netlists/c5c7_ref/`](../netlists/c5c7_ref/README.md) |
| C6 bias reference | `sch/c6_bias.sch` | [`netlists/c6_bias/`](../netlists/c6_bias/README.md) |
| C10 reset common-mode buffer | `sch/vocm_rst_buf.sch` | [`netlists/c10_vocmbuf/`](../netlists/c10_vocmbuf/README.md) |
| Top (full analog chip) | `sch/sd_mod_top.sch` | [`netlists/top/`](../netlists/top/README.md) |

## Opening and exporting

Needs xschem and the SKY130A PDK (`PDK_ROOT` and `PDK=sky130A` set, as in the IIC-OSIC-TOOLS container). To open a cell:
`xschem --rcfile design/xschemrc design/sch/ota1.sch`. To export its netlist, from the repository root:

```bash
xschem -q -x -r -n -s --rcfile design/xschemrc -o /tmp/xs -N ota1.spice design/sch/ota1.sch
```

Replace `ota1` by any cell in `design/sch/` (`sd_mod_top` gives the top; its export is kept as
[`netlists/xschem_export/sd_mod_top.spice`](../netlists/xschem_export/sd_mod_top.spice)). `xschemrc` adds `design/sch/` to the
symbol path; for the cells in `sch_pub/` or `sch_pub_stages/` set `WO94_SCH` to that folder first. **Not checked in this
repository:** that the schematics or their exported netlists are connection-equivalent to the block netlists of record (see
[Known limits](../README.md#known-limits)). The scripts that did this check (and the netgen LVS) are not distributed here.

Renders of the top, OTA1, C3, C4, C5/C7 and C6 schematics are in [`docs/figures/`](../docs/figures/README.md).
