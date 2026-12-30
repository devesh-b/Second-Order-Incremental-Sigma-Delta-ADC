# Bias block: trim, start-up and power-up detector: decks

[← simulations index](../README.md) · results: [`results/bias/`](../../results/bias/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/bias/`](../../results/bias/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/bias
mkdir -p run && cd run && ngspice -b ../decks/trim/c6f_tt_27_3.3_none.cir
```

Must-fail decks (both rejected): `decks/trim/c6f_tt_27_3.3_hog.cir`, `decks/trim/c6f_tt_27_3.3_trim_open.cir` and `decks/startup/cz_pw0-1m-tog_ff_125_3.6_swapsel*.cir`.

## Decks

- `decks/startup/*.cir` (12 decks)
- `decks/trim/*.cir` (33 decks)
