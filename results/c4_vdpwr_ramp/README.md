# Power-up with a VDPWR ramp

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [04 Switches and phases](../../blocks/04_Switches_and_Phases/README.md)

| | |
|---|---|
| What it measures | When `pwrok` releases the level shifters while VDPWR ramps (1 µs, 100 µs, staircase, normal), and the charge drawn from the references at each VDPWR level. |
| Corners | 9 corners incl. sf/−40 low and high VDPWR. |
| Limit and status | `isl` closed and phases held until the up-shifters are valid ([C4-P2](../../docs/limits_table.md#c4-p2), OPEN). |
| Headline | `pwrok` asserts before the up-shifters are valid (see `verdicts.json`); reference charge per VDPWR level in `iso_analysis_output.txt`. |
| How to rerun | Decks and run command: [`simulations/c4_vdpwr_ramp/`](../../simulations/c4_vdpwr_ramp/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/c4_vdpwr_ramp/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. `ngspice -b ../decks/sf_m40_ls_1us_def.cir` (sf/−40, 1 µs VDPWR ramp) writes `tmp_sf_m40_ls_vd1.62_tr1e-06_def_none_4M_base.raw`; `simulations/c4_vdpwr_ramp/decks/sf_m40_ls_stair_def.cir` is the staircase ramp. Deck lines: `.lib ... sf`, `.temp -40`, `.option reltol=1e-4 method=gear`. The other decks were not kept; `run_specs.txt` lists every run (corner, VDPWR, ramp, options) and `verdicts.json` holds every verdict (`pwrok` asserts before the up-shifters are valid). |
| Original run folder(s) | c4_vdpwr_ramp_study_2026-12-28 |

The 36 per-run JSON files were not kept; `verdicts.json` holds every run's verdict.

Simulation only, pre-layout.

## Files

- decks: in [`simulations/c4_vdpwr_ramp/`](../../simulations/c4_vdpwr_ramp/README.md)
- `iso_analysis_output.txt`
- `run_specs.txt`
- `verdicts.json`
