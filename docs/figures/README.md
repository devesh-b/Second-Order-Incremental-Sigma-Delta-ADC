# Figures

[← back to the docs index](../README.md)

Every figure here is the architecture drawing, the block map, a render of a schematic in `design/`, a waveform
plot made from a full-chip simulation run, or a result plot made from raw result files in this repository. None is a layout or a silicon result.

## Architecture

| File | Shows | Source |
|---|---|---|
| `sigma-delta-schematic.svg`, `sigma-delta-schematic.png` | Architecture schematic of the second-order incremental modulator: fully differential, switched-capacitor, shared sampling capacitor for input and DAC, 1-bit quantiser, on-chip decimator. Simplified: not transistor level; it omits the OTA choppers, the early/late bottom-plate sample phases, the common-mode feedback and the bias. | drawing (SVG, with a 2× PNG render) |
| `fig_block_map.png` | Block map: signal path and support blocks, numbered by block page | a drawing, no data |

## Block schematics

Transistor-level and block-level figures of every block, in [`schematics/`](schematics/README.md) (SVG with outlined text, and PNG).

## Result plots made from this repository's data

Drawn with matplotlib by plot scripts that are not distributed here. Every number drawn was parsed from the source file
named below (the figure footer names it as the run wrote it); only limit lines were typed in.

| File | Shows | Source data |
|---|---|---|
| `fig_supply_current.png` | Full-chip analog supply current per sub-block at ff/125 °C/3.6 V, boost, N 16: 236.4 µA (trim code 4), 243.1 µA (code 5), **251.7 µA (code 5 + 1 pF extra wire, the NOT MET stress case)**, against the 250 µA limit. | `results/supply_current/G9c_code4.blk.txt`, `G9a_code5_r2.blk.txt`, `G9b_code5_wire1pF.blk.txt` |
| `fig_memory_runs.png` | Every scored run of the inter-conversion memory test of 27 Dec 2026, coloured by verdict: valid pass, valid fail (+1.363 ppm, default solver set), invalid (not counted), must-fail copy caught, and must-fail copies **not** caught (blind). | `results/memory_reset/runs_data.txt` (the `*.final.txt` sections) |
| `fig_c3_offset_mc.png` | Comparator offset, Monte Carlo per corner group, with the broken copy | `results/comparator_offset_mc/fz_stats.json` |
| `fig_c3_kickback.png` | Comparator kickback, peak and recovered, per corner deck | `results/comparator_kickback/score_kick.txt` |
| `fig_ota2_offset_mc.png` | OTA2 offset, every Monte Carlo sample per corner, with the broken copy | `results/ota2_offset_mc/data/` |
| `fig_c6_trim.png` | Bias trim step and residual per corner | `results/bias/score_c6.txt` |
| `fig_vg_leakage.png` | Virtual-ground leakage against temperature, ff/3.6 V | `results/leakage/score_leak.txt` |

## Waveforms from full-chip transistor-level runs

These were made by the project's waveform-gallery script from the raw CSV waveforms of each run. The raw CSV files
are 1–4.5 GB per run and are **not** in this repository; the scored numbers for the same runs are.
The title of `wave_boost_toggle_bias.png` names a row number of the specification (row 103: after a boost toggle the bias currents settle inside ±0.1 %).

| File | Shows | Run / corner |
|---|---|---|
| `wave_one_conversion_u0p5.png` | One conversion at u = +0.5: reset window, then 16 clock cycles of integrator 1, integrator 2 and the comparator bit. | full chip, tt/27 °C/3.3 V, N 256, boost |
| `wave_bitstream.png` | The 256-bit streams of three conversions (u = +0.5, +0.9, −0.9) and the running bits-only code. Ones: 191, 242, 14 of 256. | same run |
| `wave_code_vs_input.png` | Converted value against input at the only three input levels simulated (+0.5, +0.9, −0.9), N 16 to 1024. The error is odd in u, about +225 ppm FSR at 0.5 and ±408 ppm at ±0.9: a gain error of about 0.09 % (fit gain 1.00091), inside the 0.5 % gain-error limit. **Three points are not an INL measurement.** | tt/27 °C/3.3 V |
| `wave_boost_toggle_bias.png` | After a boost-up toggle the four bias currents settle inside ±0.1 % (worst 0.006 %). | ff/125/3.6 |

## Schematic renders (`design/`)

Renders of the current schematics. Each picture was rendered on or after the date its `.sch` file was last written.

| File | Cell | Schematic file |
|---|---|---|
| `sch_top.png` | `sd_mod_top`: the whole analog modulator, signal flow left to right (input sampling → DAC → integrator 1 → integrator 2 → quantiser; bias, reset reference, phases below) | `design/sch_pub_stages/sd_mod_top.sch` |
| `sch_ota1.png`, `sch_ota1_blocks.png` | OTA1 (folded cascode, SC CMFB) and its block view | `design/sch_pub_stages/ota1.sch`, `ota1_blocks.sch` |
| `sch_c3_comp.png`, `sch_c3_comp_blocks.png` | Comparator | `design/sch_pub_stages/c3_comp.sch`, `c3_comp_blocks.sch` |
| `sch_c4_gen.png` | Phase generator, level shifters, VDPWR detector (current design; a fix of this block is in progress) | `design/sch_pub/c4_gen.sch` |
| `sch_c5c7_ref.png` | Common-mode reference string | `design/sch_pub/c5c7_ref.sch` |
| `sch_c6_bias.png`, `sch_c6_bias_blocks.png` | Bias reference with trim, boost and `bias_ok` | `design/sch_pub_stages/c6_bias.sch`, `c6_bias_blocks.sch` |

No OTA2 render is included: the available picture is older than the last write of `ota2.sch`.
