# Blocks

[← main README](../README.md) · [limits table](../docs/limits_table.md) · [results index](../results/README.md)

One page per block, in the same order on every page: status line, what it is (with its schematic), headline numbers
(each linked to its row of the limits table), the list of simulations (bench, corners, result, figure, data folder and
design date), corners, how to rerun, and known limits. The design is in [`design/`](../design/README.md) (schematics), [`netlists/`](../netlists/README.md) and [`rtl/`](../rtl/README.md).

<p align="center">
  <img src="../docs/figures/fig_block_map.png" width="90%" alt="Block map"><br>
  <em>Block map: signal path on the top row, support blocks below; the number is the page.</em>
</p>

| Page | Block | Source folder | Status in short |
|---|---|---|---|
| [01 OTA1](01_OTA1/README.md) | First integrator amplifier | `netlists/c1_ota1/` | gain, offset, slew MET (thin); gate B precision at fs/125/3.0 **NOT MET** (not converged) |
| [02 OTA2](02_OTA2/README.md) | Second integrator amplifier | `netlists/c2_ota2/` | gain MET (thin), offset MET; boost gate B no data |
| [03 Comparator](03_Comparator/README.md) | StrongARM 1-bit quantiser | `netlists/c3_comp/` | offset, decision time, kickback MET; reset must-fail **OPEN** |
| [04 Switches and phases](04_Switches_and_Phases/README.md) | Switches, phase generator, level shifters, `pwrok` | `netlists/c4_sw/` | 4 findings **OPEN**, fix in progress; leakage at ff/100 **NOT MET** |
| [05 References](05_References/README.md) | Common-mode resistor string on VREF+ | `netlists/c5c7_ref/` | bench checks only |
| [06 Bias](06_Bias/README.md) | Bias reference, trim, boost, start-up | `netlists/c6_bias/` | own current, tempco, trim MET (thin); 125 °C tempco no data |
| [07 Digital](07_Digital/README.md) | Decimator, sequencer, read-out, wrapper | `rtl/c9_digital/`, `rtl/cz_wrapper/` | RTL and gate level MET; one slew row **OPEN** |
| [08 Reset buffer](08_ResetBuffer/README.md) | `vocm_rst` buffer | `netlists/c10_vocmbuf/` | peak MET; stability no data; must-fail **BLIND** |
| [Top level](top_level/README.md) | Full modulator, full-chip bench | `netlists/top/`, `design/` | memory MET at the spot set; current stress case **NOT MET**; 2 must-fails **BLIND** |

Rows marked *planned* in a Simulations table are runs that are set up but not yet finished; they are filled in as the
results arrive ([how](../tools/import_results.md)).
