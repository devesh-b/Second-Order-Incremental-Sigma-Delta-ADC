# gm/Id sizing table

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block pages: [blocks](../../blocks/README.md)

| | |
|---|---|
| What it measures | gm/Id against current density of the SKY130 devices used for sizing (`pfet_01v8`, `nfet_01v8`, `pfet_g5v0d10v5`) at tt, ss and ff, W 10 µm, several L, \|Vds\| 0.5 V, four temperatures; a W-bin check; switch leakage against temperature (`leak_temp.sp`). |
| Corners | tt, ss, ff; four temperatures (in each deck). |
| Limit and status | No limit row: a design input, not a result. |
| Headline | `gmid_table.json`: the reduced table (`rows`), worst cases, `.op` cross-check, the reduction's self-test (a wrong column and a bumped curve are caught, the clean curves pass) and `problems` (empty). |
| How to rerun | Decks and run command: [`simulations/gmid_sizing/`](../../simulations/gmid_sizing/README.md). From `simulations/gmid_sizing/`, with `PDK_ROOT` set to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` line): `ngspice -b ../decks/gmid_01v8_tt.sp` (`.option gmin=1e-18`) writes its CSV files (named in its first comment line) to the current folder. The reduction to `gmid_table.json` was done by a script that is not distributed. |
| Original run folder(s) | — |

Simulation only, pre-layout.

## Files

- decks: in [`simulations/gmid_sizing/`](../../simulations/gmid_sizing/README.md)
- `gmid_table.json`
