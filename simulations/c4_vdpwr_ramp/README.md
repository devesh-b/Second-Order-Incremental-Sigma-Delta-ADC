# Power-up with a VDPWR ramp: decks

[← simulations index](../README.md) · results: [`results/c4_vdpwr_ramp/`](../../results/c4_vdpwr_ramp/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/c4_vdpwr_ramp/`](../../results/c4_vdpwr_ramp/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/c4_vdpwr_ramp
mkdir -p run && cd run && ngspice -b ../decks/sf_m40_ls_1us_def.cir
```

No must-fail deck is kept for this topic.

## Decks

- `decks/sf_m40_ls_1us_def.cir`
- `decks/sf_m40_ls_stair_def.cir`
