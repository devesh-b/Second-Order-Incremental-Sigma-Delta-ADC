# Documentation index

[← back to the main README](../README.md)

| Document | What is in it |
|---|---|
| [../blocks/README.md](../blocks/README.md) | **One page per block**: status, headline numbers, simulation list with figures and data, how to run, known limits |
| [limits_table.md](limits_table.md) | **Every limit, its measured value, status and source** (101 rows), failures and gaps first |
| [specification.md](specification.md) | The main numbers of the design specification: system, accuracy targets, block limits |
| [supply_and_pins.md](supply_and_pins.md) | Supplies, power-up, analog and digital ports, how the host reads a result |
| [glossary.md](glossary.md) | Incremental-ADC, circuit and verification terms used in this repository |
| [figures/README.md](figures/README.md) | Every figure with its caption and source |
| [../results/README.md](../results/README.md) | Simulations index: one folder per topic, with block, headline number and status |
| [../tools/README.md](../tools/README.md) | Self-check and what it does not check; [adding a result](../tools/import_results.md) |

## Block pages and source folders

| Block page | Source folder |
|---|---|
| [01 OTA1](../blocks/01_OTA1/README.md) | [netlists/c1_ota1](../netlists/c1_ota1/README.md) |
| [02 OTA2](../blocks/02_OTA2/README.md) | [netlists/c2_ota2](../netlists/c2_ota2/README.md) |
| [03 Comparator](../blocks/03_Comparator/README.md) | [netlists/c3_comp](../netlists/c3_comp/README.md) |
| [04 Switches and phases](../blocks/04_Switches_and_Phases/README.md) | [netlists/c4_sw](../netlists/c4_sw/README.md) |
| [05 References](../blocks/05_References/README.md) | [netlists/c5c7_ref](../netlists/c5c7_ref/README.md) |
| [06 Bias](../blocks/06_Bias/README.md) | [netlists/c6_bias](../netlists/c6_bias/README.md) |
| [07 Digital](../blocks/07_Digital/README.md) | [rtl/c9_digital](../rtl/c9_digital/README.md), [rtl/cz_wrapper](../rtl/cz_wrapper/README.md) |
| [08 Reset buffer](../blocks/08_ResetBuffer/README.md) | [netlists/c10_vocmbuf](../netlists/c10_vocmbuf/README.md) |
| [Top level](../blocks/top_level/README.md) | [netlists/top](../netlists/top/README.md), [design](../design/README.md) |

## Evidence rules used throughout

- A limit is met only under the rule it states, at every corner it names. A run that does not converge, or whose
  control pair is out of limit, is **INVALID**: neither a pass nor a fail.
- Every gate has a deliberately broken copy that must fail; where it does not, the row says **BLIND**.
- Numbers are copied, not rounded up; margins are computed from the measured and limit values.
- Simulation only, pre-layout. No full-chip Monte Carlo. Every result carries the date of its design; results that
  depend on the switch-and-phase block are pre-fix and are refreshed after its fix.
- Numbers from the Python behavioural model are labelled **behavioural model (not included in this repo)**.
