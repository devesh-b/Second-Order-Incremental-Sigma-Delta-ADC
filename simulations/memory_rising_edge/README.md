# Memory and residue on the rising reset edge: decks

[← simulations index](../README.md) · results: [`results/memory_rising_edge/`](../../results/memory_rising_edge/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/memory_rising_edge/`](../../results/memory_rising_edge/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/memory_rising_edge
mkdir -p run && cd run && ngspice -b ../decks/T_fsBoost.cir
```

Must-fail decks have `MF` in the name: `decks/*_MF*.cir` (`*_noreset_MF`: no reset; `*_noA8_MF*`: A8 gating removed).

## Decks

- `decks/*.cir` (28 decks)
