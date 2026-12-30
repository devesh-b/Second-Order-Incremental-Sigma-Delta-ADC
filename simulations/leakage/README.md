# Virtual-ground leakage against temperature: decks

[← simulations index](../README.md) · results: [`results/leakage/`](../../results/leakage/README.md)

The SPICE decks of this topic, nothing else. What they measure, the corners, the limit, the status and the headline number
are in [`results/leakage/`](../../results/leakage/README.md), which also says which output to compare.

## Run

Needs ngspice and SKY130A (`PDK_ROOT` = the folder that holds `sky130A/`). Each deck writes its output files to the
current folder, so run it in an empty folder:

```bash
cd simulations/leakage
mkdir -p run && cd run && ngspice -b ../decks/leak_ff_100_x_none.sp
```

Must-fail deck: `decks/leak_ff_110_x_noderate.sp` (N 4096 case without derating; rejected).

## Decks

- `decks/leak_ff_100_x_none.sp`
- `decks/leak_ff_110_x_noderate.sp`
- `decks/leak_ff_110_x_none.sp`
- `decks/leak_ff_110_x_sgx6.sp`
- `decks/leak_ff_125_x_none.sp`
- `decks/leak_ff_85_x_none.sp`
