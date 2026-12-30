# gm/Id sizing table: decks

[← simulations index](../README.md) · results: [`results/gmid_sizing/`](../../results/gmid_sizing/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/gmid_sizing/`](../../results/gmid_sizing/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/gmid_sizing
mkdir -p run && cd run && ngspice -b ../decks/gmid_01v8_tt.sp
```

No must-fail deck: a design input, not a judged result.

## Decks

- `decks/*.sp` (11 decks)
