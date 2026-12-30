# Schematics

[← back to the figures index](../README.md)

Transistor-level and block-level figures of the blocks, drawn in the style of the architecture schematic. Each block
page shows its own figures under "Schematic". The figures were drawn from the block netlists with a script that is not
distributed here; when drawn, each transistor-level figure was checked by that script against the netlist (device names,
models and connections, not sizes). That check cannot be re-run from this repository. The W/L tables in the figures are
printed from the netlist text.

Conventions: devices carry the instance names of the design netlists. A MOSFET bulk that is not drawn is at its rail
(NMOS to ground, PMOS to V_DD). Repeated labels are the same net; a flag-shaped connector marks a net that continues
elsewhere. "×n" beside a transistor means n parallel devices drawn as one symbol. Wire crossings without a dot are not
connected. Phase names: φ_1 is the sample half, φ_2 the integrate half (early φ_1e, φ_2e; late φ_1l, φ_2l).

The switch and phase block (figures `c4_*`) is being reworked; those three figures show the current design and will change.

| Figure (SVG, PNG) | Block page | Caption | Netlist in `netlists/` |
|---|---|---|---|
| [`ota1_core.svg`](ota1_core.svg), [`ota1_core.png`](ota1_core.png) | [01_OTA1](../../../blocks/01_OTA1/README.md) | OTA1 core: folded-cascode amplifier with a PMOS input pair, input and fold choppers, island shunts and output clamps. Common-mode feedback and bias are in the next two figures. | `netlists/c1_ota1/ota1.spice` |
| [`ota1_cmfb.svg`](ota1_cmfb.svg), [`ota1_cmfb.png`](ota1_cmfb.png) | [01_OTA1](../../../blocks/01_OTA1/README.md) | OTA1 common-mode feedback and start-up: switched-capacitor sense, slow gm-C path, start-up clamps and the reset inverter. | `netlists/c1_ota1/ota1.spice` |
| [`ota1_bias.svg`](ota1_bias.svg), [`ota1_bias.png`](ota1_bias.png) | [01_OTA1](../../../blocks/01_OTA1/README.md) | OTA1 bias network: reference diodes, a replica of the folded branch that sets the cascode biases, and the boost switch. | `netlists/c1_ota1/ota1.spice` |
| [`ota2_core.svg`](ota2_core.svg), [`ota2_core.png`](ota2_core.png) | [02_OTA2](../../../blocks/02_OTA2/README.md) | OTA2 core: the OTA1 cell with OTA2 sizes and no choppers. Its common-mode feedback is the OTA1 circuit with OTA2 sizes, and its bias nets come from OTA1. | `netlists/c2_ota2/ota2.spice` |
| [`c3_comparator.svg`](c3_comparator.svg), [`c3_comparator.png`](c3_comparator.png) | [03_Comparator](../../../blocks/03_Comparator/README.md) | Comparator: StrongARM latch with 5 V input pair and cascodes, keepers and buffers, followed by a NAND set-reset latch. | `netlists/c3_comp/c3_comp.spice` |
| [`switch_network.svg`](switch_network.svg), [`switch_network.png`](switch_network.png) | [04_Switches_and_Phases](../../../blocks/04_Switches_and_Phases/README.md) | Switched-capacitor network at switch level, both halves: input multiplexer, sampling and integration capacitors, both OTAs, comparator and reset shorts. | `netlists/xschem_export/sd_mod_top.spice` |
| [`c4_phase_core.svg`](c4_phase_core.svg), [`c4_phase_core.png`](c4_phase_core.png) | [04_Switches_and_Phases](../../../blocks/04_Switches_and_Phases/README.md) | Phase generator, core: supply detector, f_s gating, cross-coupled NAND pair with gap delays, and the early and late phases. The switch and phase block is being reworked, so this figure shows the current design and will change. | `netlists/c4_sw/c4_gen.spice` |
| [`c4_phase_gating.svg`](c4_phase_gating.svg), [`c4_phase_gating.png`](c4_phase_gating.png) | [04_Switches_and_Phases](../../../blocks/04_Switches_and_Phases/README.md) | Phase generator, gating and drivers: level shifters for the control signals, the gated phases and the 13 phase drivers. The switch and phase block is being reworked, so this figure shows the current design and will change. | `netlists/c4_sw/c4_gen.spice` |
| [`c4_chop_strobe_reset.svg`](c4_chop_strobe_reset.svg), [`c4_chop_strobe_reset.png`](c4_chop_strobe_reset.png) | [04_Switches_and_Phases](../../../blocks/04_Switches_and_Phases/README.md) | Phase generator, chopper, comparator strobe and reset control: (a) OTA chopper clocks, (b) strobe, (c) island and clamp control. The switch and phase block is being reworked, so this figure shows the current design and will change. | `netlists/c4_sw/c4_gen.spice` |
| [`c5c7_cm_string.svg`](c5c7_cm_string.svg), [`c5c7_cm_string.png`](c5c7_cm_string.png) | [05_References](../../../blocks/05_References/README.md) | Common-mode reference string: 44 equal polysilicon resistors from V_REFP to ground with decoupled taps V_SCM, V_ICM and V_OCM. | `netlists/c5c7_ref/c5c7_ref.spice` |
| [`c6_core.svg`](c6_core.svg), [`c6_core.png`](c6_core.png) | [06_Bias](../../../blocks/06_Bias/README.md) | Bias, bandgap core: current-mode bandgap with a two-stage amplifier that sets the gate voltage V_G. | `netlists/c6_bias/c6_bias.spice` |
| [`c6_distribution.svg`](c6_distribution.svg), [`c6_distribution.png`](c6_distribution.png) | [06_Bias](../../../blocks/06_Bias/README.md) | Bias, trim and distribution: master and trim legs, boost-switched diode, and the port mirrors for the OTA tails, loads and ibn. | `netlists/c6_bias/c6_bias.spice` |
| [`c6_startup.svg`](c6_startup.svg), [`c6_startup.png`](c6_startup.png) | [06_Bias](../../../blocks/06_Bias/README.md) | Bias, start-up and status: core-off flag, pnp-on comparator, start-up kick, bias-valid detector and level shifters. | `netlists/c6_bias/c6_bias.spice` |
| [`c9_digital.svg`](c9_digital.svg), [`c9_digital.png`](c9_digital.png) | [07_Digital](../../../blocks/07_Digital/README.md) | Digital macro, block diagram: synchronisers, serial configuration, f_s divider, sequencer, decimator and read bus. | `rtl/c9_digital/c9_core.v` and the sub-modules in the same folder |
| [`timing.svg`](timing.svg), [`timing.png`](timing.png) | [07_Digital](../../../blocks/07_Digital/README.md) | Timing: (a) clock phases, (b) one conversion slot, (c) the two-accumulator decimator. Delays are drawn enlarged and are not simulation results. | `netlists/c4_sw/c4_gen.spice`, `rtl/c9_digital/c9_seq.v`, `rtl/c9_digital/c9_dec.v` |
| [`c10_reset_buffer.svg`](c10_reset_buffer.svg), [`c10_reset_buffer.png`](c10_reset_buffer.png) | [08_ResetBuffer](../../../blocks/08_ResetBuffer/README.md) | Reset-level buffer: two-stage Miller amplifier in unity feedback that drives V_OCM,rst from V_OCM. | `netlists/c10_vocmbuf/vocm_rst_buf.spice` |

## Text and fonts

Text in the SVG files is converted to outlines, so the files look the same on every machine; they contain no live text.
The glyph outlines are derived from Liberation Sans (Bold, Bold Italic, Regular, Italic), version 2.1.5, which is licensed
under the SIL Open Font License 1.1.
