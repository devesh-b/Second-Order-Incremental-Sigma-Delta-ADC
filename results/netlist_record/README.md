# Netlist of record before the boost-bank change

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [top level](../../blocks/top_level/README.md)

| | |
|---|---|
| What it measures | Not a simulation: the record files that tie the results to the design. |
| Corners | — |
| Limit and status | — |
| Headline | `netlists/pre_bank_record/`: the top netlist used by the runs before the 26 Dec 2026 boost-bank change (the netlist after it is `netlists/top/top_record_boost.spice`), with its hashes (`pre_bank_record/*.sha256`, `*.json` here) and the recorded output of its self-test (`diff_selftest.txt`; the generator and self-test scripts are not distributed). `netlist_of_record_proof.txt`: the recorded proof that the 25 Dec full-chip runs used the record. |
| How to rerun | Not a simulation. `netlists/pre_bank_record/` holds the netlist used before 26 Dec 2026; the `.sha256` files hold the body hashes that the `PROV` lines quote. |
| Original run folder(s) | top_netlist_record_2026-12-25, design_package_2026-12-25 |

Simulation only, pre-layout.

## Files

- `netlist_of_record_proof.txt`
- `pre_bank_record/diff_selftest.txt`
- `pre_bank_record/top_record_base.json`
- `pre_bank_record/top_record_base.sha256`
- `netlists/pre_bank_record/top_record_base.spice`
- `pre_bank_record/top_record_boost.json`
- `pre_bank_record/top_record_boost.sha256`
- `netlists/pre_bank_record/top_record_boost.spice`
