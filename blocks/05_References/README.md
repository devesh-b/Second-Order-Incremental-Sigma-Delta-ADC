# 05 · Common-mode references (resistor string)

[← all blocks](../README.md) · [main README](../../README.md) · [limits table](../../docs/limits_table.md) · source: [`netlists/c5c7_ref/`](../../netlists/c5c7_ref/README.md)

**Status:** no limit row of its own (its levels enter the OTA, reset and memory rows) · design of 29 Dec 2026, pre-layout

## What it is

One string of 44 equal high-resistance poly units from VREF+ to ground, with taps for the common-mode levels:
`vscm` 1.024 V (VREF/2), `vicm` 1.210 V and `vocm` 1.489 V, each with a MIM decap of about 1 pF. The string sits on
VREF+, not on VAPWR, so the levels are ratiometric and do not move with the analog supply; its DC load (about 4 µA) is
on the reference pin. There is no buffer: every load is a gate or a switched-capacitor kick.

<p align="center">
  <img src="../../docs/figures/sch_c5c7_ref.png" width="70%" alt="Common-mode reference string schematic"><br>
  <em>Reference string, rendered from <code>design/sch_pub/c5c7_ref.sch</code>.</em>
</p>

## Schematic

<p align="center">
  <a href="../../docs/figures/schematics/c5c7_cm_string.svg"><img src="../../docs/figures/schematics/c5c7_cm_string.png" width="95%" alt="c5c7 cm string schematic"></a><br>
  <em>Common-mode reference string: 44 equal polysilicon resistors from V_REFP to ground with decoupled taps V_SCM, V_ICM and V_OCM. (<a href="../../docs/figures/schematics/c5c7_cm_string.svg">SVG</a>)</em>
</p>

## Bench checks (from the bench, not limit rows)

| Check | Limit in the bench | Broken copy that must fail |
|---|---|---|
| DC levels | `vicm` in 1.1–1.3 V; \|`vocm` − 1.5 V\| ≤ 50 mV; \|`vscm` − VREF/2\| ≤ 2 mV; I(VREF) ≤ 5 µA | tap moved (`vicm` on unit 22) |
| Loaded average shift | ≤ 10 mV on each tap under its switched-capacitor load at 4 MHz | short-mode load on `vicm` |
| Ripple | reported only | — |

## Simulations

The *Bench and mode* column names the bench script and mode each run used. Those benches, the deck generators and the scorers are not distributed in this repository; what each run left (decks where kept, summaries, verdicts) is in its results folder.

| # | Simulation | Bench and mode | Corners | Result | Figure | Data | Date |
|---|---|---|---|---|---|---|---|
| 1 | Tap voltages and string current, loaded and unloaded | `c5c7_ref.py run` | 9 PVT | *planned* | *planned* | *planned* | — |

## How to rerun

The block netlist is `netlists/c5c7_ref/c5c7_ref.spice`; the schematic is `design/sch/c5c7_ref.sch`.
The other runs on this page cannot be re-run from this repository: their decks were written by bench scripts that are not distributed here.

## Known limits

- No dedicated result folder is in this repository yet; the tap levels are present in every full-chip run.
- The reference input range below 2.048 V has no data ([SYS-04](../../docs/limits_table.md#sys-04)).
