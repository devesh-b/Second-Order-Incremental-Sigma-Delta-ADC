# OTA2 coupling and isolation study: decks

[← simulations index](../README.md) · results: [`results/ota2_coupling/`](../../results/ota2_coupling/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/ota2_coupling/`](../../results/ota2_coupling/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/ota2_coupling
mkdir -p run && cd run && ngspice -b ../decks/T1/opac_ff125_b0.sp
```

Must-fail decks: `decks/*/*_nc_short.sp` (the broken copy of the bench).

## Decks

- `decks/T0/*.sp` (14 decks)
- `decks/T0s/tran_ff125_b0.sp`
- `decks/T0s/tran_ff125_b1.sp`
- `decks/T0s/tran_fs125_b0.sp`
- `decks/T0s/tran_fs125_b1.sp`
- `decks/T1/*.sp` (36 decks)
- `decks/T1r/*.sp` (10 decks)
- `decks/T1s/tran_ff125_b0.sp`
- `decks/T1s/tran_ff125_b1.sp`
- `decks/T1s/tran_fs125_b0.sp`
- `decks/T1s/tran_fs125_b1.sp`
- `decks/T2/*.sp` (10 decks)
- `decks/T3/*.sp` (10 decks)
- `decks/T4/*.sp` (10 decks)
- `decks/T5/*.sp` (8 decks)
- `decks/T6/*.sp` (8 decks)
