# Analog supply current per block: decks

[← simulations index](../README.md) · results: [`results/supply_current/`](../../results/supply_current/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/supply_current/`](../../results/supply_current/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/supply_current
mkdir -p run && cd run && ngspice -b ../decks/G9a_code5.cir
```

No must-fail deck is kept for this topic.

## Decks

- `decks/G9a_code5.cir`
- `decks/G9a_code5_r2.cir`
- `decks/G9b_code5_wire1pF.cir`
- `decks/G9b_code5_wire1pF_r2.cir`
- `decks/G9c_code4.cir`
