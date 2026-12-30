# Results index

[← main README](../README.md) · [block pages](../blocks/README.md) · [limits table](../docs/limits_table.md) · [glossary](../docs/glossary.md)

One folder per simulation topic. Every folder has a `README.md` (what it measures, corners, how to rerun, limit and
status, headline number, original run folder) and only the files that support that headline: the scored summary or
metrics and the judged verdicts (including every must-fail verdict). The SPICE decks are in
[`simulations/<topic>/decks/`](../simulations/README.md), under the same topic name.
No scripts are kept: the deck generators, benches and scorers are not distributed in this repository. Each README that
has decks gives the `ngspice -b` command, the output file the deck writes and the headline number to compare; topics
without a deck say so in the same row. Numbers in the files are as written by the runs; only comment lines, library
paths and output file paths were reworded before publication.

## Running a deck

The decks and their run commands are in [`simulations/`](../simulations/README.md), one folder per topic that has decks.

## Topics without a deck

`comparator_offset_mc`, `comparator_sizing`, `gate_b_inl`, `memory_reset`, `ota1_boost_bank`, `ota1_noise`,
`ota2_hot_settling`, `ota2_offset_mc`, `ota2_reset_apply`, `overload_detector`, `reset_buffer_choice`,
`reset_buffer_offset_mc`, `c4_fix_in_progress`, `test_structures` (AMON decks are in development and are templates).
The decks of these runs were generated at run time and are not in the saved run folders; where a later local re-run of
a topic existed, its decks were not used because its numbers differ from the quoted ones. `digital_reset_option` is RTL
(no SPICE) and `netlist_record` holds record netlists, not simulations.

**Simulation only, pre-layout.** Results are on the design of 29 Dec 2026 or earlier. Rows marked *pre-fix* depend on
the switch-and-phase block (C4), which is being updated; they will be refreshed after the fix.

## Topics

| Topic | Block | Headline | Status | Folder |
|---|---|---|---|---|
| OTA1 sampled noise | 01 OTA1 | 180–211 µV; bench reads REJECT (lint, broken copies not caught) | OTA-06 judged on the 17 Dec value | [ota1_noise](ota1_noise/README.md) |
| Gate B in-loop INL (pre-fix) | 01 OTA1 / top | tt x2 0.556 ppm converged; fs/125/3.0 x1 not converged | MET (OTA-07b), **NOT MET** (OTA-07) | [gate_b_inl](gate_b_inl/README.md) |
| OTA1 boost-bank drive and toggle | 01 OTA1 / 06 Bias | currents within ±0.1 % (worst 0.006 %); stuck-bank copy FAIL | bench PASS (no limit row) | [ota1_boost_bank](ota1_boost_bank/README.md) |
| OTA1 with the analog reset open (pre-fix) | 01 OTA1 / 04 C4 | ff/125/3.6 pair Vds 2.93 V for 1.50 ms; ss/−40 inconclusive | **OPEN**, C4-P2 | [ota1_open_isl](ota1_open_isl/README.md) |
| OTA2 offset Monte Carlo | 02 OTA2 | \|μ\|+3σ 10.2 / 9.5 / 8.6 mV; broken copy 30.8 mV rejected | bench PASS (no limit row) | [ota2_offset_mc](ota2_offset_mc/README.md) |
| OTA2 bench with reset applied | 02 OTA2 | per-run results | — | [ota2_reset_apply](ota2_reset_apply/README.md) |
| OTA2 coupling and isolation | 02 OTA2 | table of decks T0–T6 | — (no limit row) | [ota2_coupling](ota2_coupling/README.md) |
| OTA2 settling at 125 °C | 02 OTA2 | table, nominal and broken copies | — (no limit row) | [ota2_hot_settling](ota2_hot_settling/README.md) |
| Comparator offset Monte Carlo | 03 Comparator | worst \|μ\|+3σ 54.56 mV; broken copy 103.7 mV rejected | MET (thin), CMP-01 | [comparator_offset_mc](comparator_offset_mc/README.md) |
| Comparator sizing | 03 Comparator | W 5.5 µm pair with keepers chosen | — (no limit row) | [comparator_sizing](comparator_sizing/README.md) |
| Comparator kickback (pre-fix) | 03 Comparator | 1.818 mV peak, 0.445 mV recovered; 4 hot decks over | MET, CMP-03 | [comparator_kickback](comparator_kickback/README.md) |
| Comparator overload gate (pre-fix) | 03 Comparator | nominal pass_e; no-reset copy fails release | **OPEN**, CMP-05 | [comparator_overload_gate](comparator_overload_gate/README.md) |
| Virtual-ground leakage | 04 C4 | 23.41 pA at ff/100 (limit 20 pA); 149.65 pA at ff/125 | **NOT MET** VG-01, MET VG-02 | [leakage](leakage/README.md) |
| Power-up with a VDPWR ramp | 04 C4 | `pwrok` asserts before the up-shifters are valid | **OPEN**, C4-P2 | [c4_vdpwr_ramp](c4_vdpwr_ramp/README.md) |
| C4 v1.1 fix | 04 C4 | summary tables only | *work in progress* | [c4_fix_in_progress](c4_fix_in_progress/README.md) |
| Bias trim, start-up, power-up detector | 06 Bias | step 5.99 %, residual 2.18 %; detector worst 0.886 | MET (thin), BIAS-04 | [bias](bias/README.md) |
| Analog supply current (pre-fix) | top / 06 Bias | 236.4 / 243.1 / **251.7 µA** (stress case) | MET (thin) PWR-02/03, **NOT MET** PWR-04 | [supply_current](supply_current/README.md) |
| Power-up stress and reset-buffer peak (pre-fix) | 01 / 08 / top | 1.798 V worst; V(vocm_rst) 2.0925 V | MET (thin) OTA-12, MET RST-22 | [powerup_stress](powerup_stress/README.md) |
| Digital reset option `rl` | 07 Digital | must-fail matrix, mutants, coverage, formal | — (no limit row; RTL) | [digital_reset_option](digital_reset_option/README.md) |
| Test structures | 07 Digital | test register 35/35 mutants killed; AMON fails its own checks | NO DATA (in development) | [test_structures](test_structures/README.md) |
| Reset buffer choice | 08 Reset buffer | two-stage Miller, Rz 600 kΩ | — (no limit row) | [reset_buffer_choice](reset_buffer_choice/README.md) |
| Reset buffer offset Monte Carlo | 08 Reset buffer | earlier variants; current buffer: scripts only | RST-12 NO DATA | [reset_buffer_offset_mc](reset_buffer_offset_mc/README.md) |
| Inter-conversion memory (pre-fix) | top | +1.363 ppm valid fail at default solver set; ±15/20 mV must-fails blind | CLOSED (judging rule) RST-04, **BLIND** RST-09 | [memory_reset](memory_reset/README.md) |
| Memory on the rising reset edge | top | all spot corners within 1 ppm; fs/125/3.0 −0.959 ppm | MET (thin) RST-03, **BLIND** RST-20b | [memory_rising_edge](memory_rising_edge/README.md) |
| Function and current at further corners | top | base current 121.16 µA worst | MET, PWR-01 | [fullchip_corners](fullchip_corners/README.md) |
| Overload detector run lengths | top | runs ≤ 21 for \|u\| ≤ 0.9, N 64 | input to SYS-02 (NO DATA) | [overload_detector](overload_detector/README.md) |
| Netlist of record before 26 Dec 2026 | top | record files, not simulations | — | [netlist_record](netlist_record/README.md) |
| gm/Id sizing table | all analog blocks | gm/Id curves of the SKY130 devices used for sizing; a design input, not a result | — | [gmid_sizing](gmid_sizing/README.md) |

## What is not kept

Deck generators, benches, scorers and judges (Python), raw waveform CSVs, launch, queue and scheduler scripts, run logs (`*.log`, `*.jsonl`), host and environment dumps,
per-run intermediate readouts, duplicate per-seed outputs, intermediate tuning rounds and superseded run folders
(earlier memory re-brackets before the rising-edge reset release, long-run launch records, VDPWR function-only spot
runs, trial layouts). Where a block page or the limits table quotes a number whose source file is not kept, it says
"design record (not in repo)". The complete run folders are not distributed in this repository.

## Adding a result

See [`tools/import_results.md`](../tools/import_results.md).
