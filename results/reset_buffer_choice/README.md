# Reset buffer: options, loading, Rz and keepers

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [08 Reset buffer](../../blocks/08_ResetBuffer/README.md)

| | |
|---|---|
| What it measures | How the reset buffer was chosen: loading of the reset node, buffer options, the Rz sweep of the compensation and the keeper trials; the must-fail copies of the applied F1 + Rz 600 kΩ change. |
| Corners | corners as in each file. |
| Limit and status | reset buffer bench rows (PM ≥ 35°, overshoot ≤ 30 %, offset). |
| Headline | two-stage Miller buffer with Rz 600 kΩ (F1) chosen; keeper option kept for later, not applied. `f1_rz600_apply_mustfails.txt`: every broken copy of the applied change and its verdict. |
| How to rerun | No SPICE deck is kept for this topic: the decks were generated for each run by scripts that are not distributed, and the generated decks are not in the saved run folder, so this run cannot be re-run from here. The kept files are the summaries and verdicts the run wrote. Summaries: `loading_b1_summary.txt`, `loading_b2_summary.txt`, `buffer_options_mc_offset.txt`, `rz_sweep_passives.txt`, `keeper_trials/`. |
| Original run folder(s) | vocm_reset_loading_2026-12-19, vocm_rst_buffer_2026-12-19, rz_sweep_2026-12-21, keeper_rz600_trials_2026-12-22, apply_F1_Rz600_2026-12-23 |

Intermediate tuning rounds (candidate specs, per-round decks, the buffer-alternatives and keeper-prestage scripts) were not kept; their outcome is the design in `netlists/c10_vocmbuf/`.

Simulation only, pre-layout.

## Files

- `buffer_options_mc_offset.txt`
- `f1_rz600_apply_mustfails.txt`
- `keeper_trials/T0_T1_summary.txt`
- `keeper_trials/T1_dip_K1.txt`
- `keeper_trials/T2_box_tables.txt`
- `keeper_trials/T3_sigma.txt`
- `keeper_trials/ibn_line_gate_area.txt`
- `keeper_trials/junction_forward_bias.txt`
- `loading_b1_summary.txt`
- `loading_b2_summary.txt`
- `rz_sweep_passives.txt`
