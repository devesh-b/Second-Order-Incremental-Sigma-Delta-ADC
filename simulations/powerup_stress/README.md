# Power-up device stress and reset-buffer peak: decks

[← simulations index](../README.md) · results: [`results/powerup_stress/`](../../results/powerup_stress/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/powerup_stress/`](../../results/powerup_stress/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/powerup_stress
mkdir -p run && cd run && ngspice -b ../decks/pu2_bev_ff125_n4.cir
```

No must-fail deck is kept (the must-fail checks are on the scorers, see the results folder).

## Decks

- `decks/pu2_bev_ff125_n2.cir`
- `decks/pu2_bev_ff125_n4.cir`
