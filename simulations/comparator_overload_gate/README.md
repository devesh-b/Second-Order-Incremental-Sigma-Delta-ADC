# Comparator overload gate on the rising reset edge: decks

[← simulations index](../README.md) · results: [`results/comparator_overload_gate/`](../../results/comparator_overload_gate/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/comparator_overload_gate/`](../../results/comparator_overload_gate/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/comparator_overload_gate
mkdir -p run && cd run && ngspice -b ../decks/C3C_e_nom_rise.cir
```

Must-fail deck: `decks/C3C_e_noreset_rise.cir` (no-reset copy).

## Decks

- `decks/C3C_e_nom_rise.cir`
- `decks/C3C_e_noreset_rise.cir`
