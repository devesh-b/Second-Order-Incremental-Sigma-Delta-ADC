# OTA1 with the analog reset open at power-up: decks

[← simulations index](../README.md) · results: [`results/ota1_open_isl/`](../../results/ota1_open_isl/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/ota1_open_isl/`](../../results/ota1_open_isl/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/ota1_open_isl
mkdir -p run && cd run && ngspice -b ../decks/ff125_on_base.cir
```

No must-fail deck: the must-fail check is the judge's own (see the results folder).

## Decks

- `decks/*.cir` (25 decks)
