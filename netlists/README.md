# Netlists (SPICE)

[← main README](../README.md) · [design (xschem)](../design/README.md) · [simulations](../simulations/README.md)

The SPICE netlists of the design (SKY130A devices). The full-chip netlist of record is the netlist the full-chip runs from
26 Dec 2026 on simulated; every block netlist is a subcircuit copied unchanged out of it. They were written by Python netlist
generators that are not distributed in this repository; the schematics in [`design/`](../design/README.md) were drawn from the
same generators. The simulation decks in [`simulations/`](../simulations/README.md) inline their circuit and do not read these files.

| Folder | Block | Netlist | README |
|---|---|---|---|
| `c1_ota1/` | C1 OTA1 | `ota1.spice` | [README](c1_ota1/README.md) |
| `c2_ota2/` | C2 OTA2 | `ota2.spice` | [README](c2_ota2/README.md) |
| `c3_comp/` | C3 comparator | `c3_comp.spice` | [README](c3_comp/README.md) |
| `c4_sw/` | C4 switches, phase generator, level shifters, VDPWR detector (**a fix of this block is in progress, not applied here**) | `c4_gen.spice` | [README](c4_sw/README.md) |
| `c5c7_ref/` | C5/C7 common-mode reference string | `c5c7_ref.spice` | [README](c5c7_ref/README.md) |
| `c6_bias/` | C6 bias reference | `c6_bias.spice` | [README](c6_bias/README.md) |
| `c10_vocmbuf/` | C10 reset common-mode buffer | `vocm_rst_buf.spice` | [README](c10_vocmbuf/README.md) |
| `top/` | full analog chip, **netlist of record** | `top_record_boost.spice`, `top_record_base.spice` | [README](top/README.md) |
| `pre_bank_record/` | full analog chip before the 26 Dec 2026 boost-bank change (used by the runs before that date) | `top_record_boost.spice`, `top_record_base.spice` | hashes and notes in [`results/netlist_record/`](../results/netlist_record/README.md) |
| `xschem_export/` | the top schematic `design/sch/sd_mod_top.sch` as exported by xschem | `sd_mod_top.spice` | export command in [`design/README.md`](../design/README.md) |

**Not checked in this repository:** that the xschem schematics or their exported netlists are connection-equivalent to these
netlists (see [Known limits](../README.md#known-limits)).
