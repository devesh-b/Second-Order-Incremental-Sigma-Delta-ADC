# Virtual-ground leakage against temperature

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [04 Switches and phases](../../blocks/04_Switches_and_Phases/README.md)

| | |
|---|---|
| What it measures | Leakage of the switches at the integrator virtual grounds and the drift it causes over one conversion. |
| Corners | ff/85, 100, 110, 125 °C at 3.6 V. |
| Limit and status | ≤ 20 pA at ff/100 ([VG-01](../../docs/limits_table.md#vg-01), NOT MET); ≤ 260 pA at ff/125 ([VG-02](../../docs/limits_table.md#vg-02), MET). |
| Headline | 7.83 / 23.41 / 49.09 / 149.65 pA; the N 4096 copy at 110 °C is rejected. |
| How to rerun | Decks and run command: [`simulations/leakage/`](../../simulations/leakage/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/leakage/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. `ngspice -b ../decks/leak_ff_100_x_none.sp` writes `leak_ff_100_x_none.csv` (columns tp, i(Vam), i(Vamc)). At tp 0.18 V the first row reads |i(Vam)| 14.78 pA plus |i(Vamc)| 8.62 pA = 23.41 pA, the headline; `score_leak.txt` holds the scored table. Decks: `leak_ff_<T>_x_none.sp` for T 85, 100, 110 and 125 °C; `leak_ff_110_x_sgx6.sp` (switch leakage ×6) and `leak_ff_110_x_noderate.sp` (the N 4096 case without derating, the must-fail copy: `score_leak.txt` rejects it). |
| Original run folder(s) | next_sims_2026-12-25 |

Simulation only, pre-layout.

## Files

- decks: in [`simulations/leakage/`](../../simulations/leakage/README.md)
- `score_leak.txt`
