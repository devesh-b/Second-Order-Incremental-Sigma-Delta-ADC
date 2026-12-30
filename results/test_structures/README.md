# Test structures (in development)

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [07 Digital](../../blocks/07_Digital/README.md)

| | |
|---|---|
| What it measures | Test register (`test_register/`), analog monitor taps AMON (`amon/`) and a ring oscillator (`ring_osc/`). Not part of `design/`. |
| Corners | RTL seeds; AMON at tt/27/3.3 and ff/125/3.6. |
| Limit and status | no spec limit ([TST-01](../../docs/limits_table.md#tst-01), [TST-02](../../docs/limits_table.md#tst-02), [TST-03](../../docs/limits_table.md#tst-03): NO DATA). |
| Headline | test register: lint clean, 6/6 seeds ACCEPT, broken-wire copy REJECT, 35/35 mutants killed (`test_register/RESULTS.txt`). AMON: does not pass its own checks yet (`amon/results.json`, `amon/worst.json`). Ring oscillator: no result kept (its script is not distributed). |
| How to rerun | Test register, from `rtl/tests/test_register/` (Icarus Verilog): `iverilog -g2012 -o t.vvp tb_cz_test.v cz_test.v ../../c9_digital/c9_*.v && vvp t.vvp` prints `TB_PASS` ; with `vvp t.vvp +BAD_WIRE` (the broken-wire copy) it prints `TB_FAIL` (both run on this repository on 29 Dec 2026: 1257 checks, 0 and 1 errors). The AMON and ring-oscillator benches are not distributed in this repository; `amon/*.json` are their recorded outputs. |
| Original run folder(s) | test_design_prestage_2026-12-28, _amon_, _ring_ |

The AMON decks and the rev 1 outputs were not kept.

Simulation only, pre-layout.

## Files

- `amon/results.json`
- `amon/worst.json`
- `amon/worst_gate.json`
- `test_register/RESULTS.txt`
- `test_register/mutants.txt`

The test-register RTL and its bench are in `rtl/tests/test_register/` (`cz_test.v`, `tb_cz_test.v`).
