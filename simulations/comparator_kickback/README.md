# Comparator kickback: decks

[← simulations index](../README.md) · results: [`results/comparator_kickback/`](../../results/comparator_kickback/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/comparator_kickback/`](../../results/comparator_kickback/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/comparator_kickback
mkdir -p run && cd run && ngspice -b ../decks/one_ss40_asym.sp
```

Must-fail deck: `decks/one_chk_rec02.sp` (recovery limit tightened by 0.2 mV; must be rejected).

## Decks

- `decks/*.sp` (15 decks)
