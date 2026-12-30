# Digital: 4-cycle reset option `rl`

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [07 Digital](../../blocks/07_Digital/README.md)

| | |
|---|---|
| What it measures | RTL, formal and gate-level checks of the `rl` option of the digital macro: coverage, formal properties, mutants and the per-test must-fail matrix. |
| Corners | RTL; gate level at tt and ss 1.60 V library corners. |
| Limit and status | digital spec rows (RTL); every mutant must be killed. |
| Headline | see `per_test_must_fail_matrix.txt` (each test against each mutant), `mutants_124_q1.txt`, `cov_base.txt` / `cov_new.txt`, `sby_q5.txt` / `sby_q6.txt`. |
| How to rerun | Not re-runnable from here: the cocotb benches, the reference model, the mutant generator and the formal set-up of the digital macro are not distributed in this repository (the RTL is in `rtl/c9_digital/`). The kept text files are the recorded matrices, mutant verdicts, coverage and formal notes. |
| Original run folder(s) | c9_rl_2026-12-22 |

Per-job logs and launcher files were not kept.

Simulation only, pre-layout.

## Files

- `cov_base.txt`
- `cov_new.txt`
- `formal_q1_blackbox_and_inrtl.txt`
- `formal_q4_F36_F37_note.txt`
- `mutants_124_q1.txt`
- `per_test_must_fail_matrix.txt`
- `sby_q5.txt`
- `sby_q6.txt`
- `stepB_runB.txt`
- `toggle_before_after.txt`
