# Comparator kickback

[← results index](../README.md) · [limits table](../../docs/limits_table.md) · block page: [03 Comparator](../../blocks/03_Comparator/README.md)

| | |
|---|---|
| What it measures | Kickback of the comparator onto the integrator-2 output, peak and recovered value, per corner deck, plus a must-fail copy with the limit tightened by 0.2 mV. |
| Corners | gate case ss/−40/1.62, R 5 %, C 1 %, 4 MHz; 9 corner decks. |
| Limit and status | ≤ 5 mV peak; recovered ≤ 0.5 mV within 0.5·t_half ([CMP-03](../../docs/limits_table.md#cmp-03), MET). |
| Headline | peak 1.818 mV, recovered 0.445 mV at the gate case; four +125 °C decks over; the limit-0.2 mV copy rejects. |
| How to rerun | Decks and run command: [`simulations/comparator_kickback/`](../../simulations/comparator_kickback/README.md). Set `PDK_ROOT` to the folder that holds `sky130A/` (ngspice expands `$PDK_ROOT` in the `.lib` and `.include` lines of the decks). Each deck writes its output files to the current folder, so run it from an empty scratch folder: from `simulations/comparator_kickback/`, `mkdir -p run && cd run && ngspice -b ../decks/<deck>`. `ngspice -b ../decks/one_ss40_asym.sp` prints `RES kpk1 0.00181798` (peak 1.818 mV) and `RES krec1 0.000445309` (recovered 0.445 mV), the headline; `score_kick.txt` lists the other decks (the deck name is the row name). Decks are named `one_<corner>_<VDD in 10 mV>_asym[_variant]`; `one_chk_rec02.sp` is the must-fail copy (recovery limit tightened by 0.2 mV) and must be rejected; `one_ss40_asym10`, `_r6`, `_r75` and `_r10c1` are the source-impedance and capacitor variants. The four +125 °C decks read over the limit. |
| Original run folder(s) | next_sims_2026-12-25 |

Pre-fix (before the C4 update).

Simulation only, pre-layout.

## Files

- decks: in [`simulations/comparator_kickback/`](../../simulations/comparator_kickback/README.md)
- `score_kick.txt`
