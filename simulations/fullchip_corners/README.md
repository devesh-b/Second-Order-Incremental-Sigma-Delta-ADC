# Full chip: function and current at further corners: decks

[← simulations index](../README.md) · results: [`results/fullchip_corners/`](../../results/fullchip_corners/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/fullchip_corners/`](../../results/fullchip_corners/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/fullchip_corners
mkdir -p run && cd run && ngspice -b ../decks/I3_ffBase_blk.cir
```

Must-fail decks have `MF` in the name: `decks/*_MF*.cir`.

## Decks

- `decks/*.cir` (51 decks)
