# Simulations

[← main README](../README.md) · [results index](../results/README.md) · [block pages](../blocks/README.md)

One folder per simulation topic that has kept SPICE decks, under the same name as its folder in
[`results/`](../results/README.md). Each folder holds only `decks/` (the decks, including the must-fail decks) and a short
`README.md` with the exact run command and which decks are the must-fail copies. What each run measures, its limit, status and
headline number are in the matching `results/<topic>/` folder. Topics without a deck are listed in the
[results index](../results/README.md#topics-without-a-deck).

| Topic | What | Decks | Results |
|---|---|---|---|
| [bias](bias/README.md) | Bias block: trim, start-up and power-up detector | 45 | [results/bias](../results/bias/README.md) |
| [c4_vdpwr_ramp](c4_vdpwr_ramp/README.md) | Power-up with a VDPWR ramp | 2 | [results/c4_vdpwr_ramp](../results/c4_vdpwr_ramp/README.md) |
| [comparator_kickback](comparator_kickback/README.md) | Comparator kickback | 15 | [results/comparator_kickback](../results/comparator_kickback/README.md) |
| [comparator_overload_gate](comparator_overload_gate/README.md) | Comparator overload gate on the rising reset edge | 2 | [results/comparator_overload_gate](../results/comparator_overload_gate/README.md) |
| [fullchip_corners](fullchip_corners/README.md) | Full chip: function and current at further corners | 51 | [results/fullchip_corners](../results/fullchip_corners/README.md) |
| [gmid_sizing](gmid_sizing/README.md) | gm/Id sizing table | 11 | [results/gmid_sizing](../results/gmid_sizing/README.md) |
| [leakage](leakage/README.md) | Virtual-ground leakage against temperature | 6 | [results/leakage](../results/leakage/README.md) |
| [memory_rising_edge](memory_rising_edge/README.md) | Memory and residue on the rising reset edge | 28 | [results/memory_rising_edge](../results/memory_rising_edge/README.md) |
| [ota1_open_isl](ota1_open_isl/README.md) | OTA1 with the analog reset open at power-up | 25 | [results/ota1_open_isl](../results/ota1_open_isl/README.md) |
| [ota2_coupling](ota2_coupling/README.md) | OTA2 coupling and isolation study | 114 | [results/ota2_coupling](../results/ota2_coupling/README.md) |
| [powerup_stress](powerup_stress/README.md) | Power-up device stress and reset-buffer peak | 2 | [results/powerup_stress](../results/powerup_stress/README.md) |
| [supply_current](supply_current/README.md) | Analog supply current per block | 5 | [results/supply_current](../results/supply_current/README.md) |

## Running a deck

Decks are plain text and run with plain `ngspice -b`. The PDK location is the placeholder `$PDK_ROOT`, which ngspice
expands in `.lib` and `.include` lines:

```
export PDK_ROOT=/path/to/the/folder/that/holds/sky130A     # e.g. ~/.ciel
mkdir -p run && cd run && ngspice -b ../decks/<deck>       # from simulations/<topic>/
```

- `.lib $PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice <corner>` and
  `.include $PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hvl/spice/sky130_fd_sc_hvl.spice` are the only external files a deck
  reads. The circuit itself is inlined in each deck (with the bench around it), so
  nothing else needs to be on the path.
- Decks write their CSV, text or raw output to the current folder (relative names), so run each one in an empty
  folder; several full-chip decks write a file of the same name.
- Reductions of the output to the quoted number (judges, scorers) are not distributed; each README names the file in
  the topic folder to compare with, or the line the deck itself prints.
- Checked on 29–30 Dec 2026 with ngspice 47 and sky130A: `simulations/ota1_open_isl/decks/ff125_on_base.cir` reproduces the
  original CSV byte for byte; `simulations/comparator_kickback/decks/one_ss40_asym.sp` prints peak 1.81798 mV and recovered
  0.445309 mV; `simulations/leakage/decks/leak_ff_100_x_none.sp` gives 14.78 + 8.62 = 23.41 pA. The hours-long full-chip decks were
  started and parsed, not run to the end here.
