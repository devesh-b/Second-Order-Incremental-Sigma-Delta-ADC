# Supplies, pins and interface

[← back to the docs index](README.md)

The block's own port list is its interface. The mapping onto a pad-limited test slot (about 1200 × 400 µm expected,
not final) is a plan, not a recorded fact.

## Supplies

| Port | Description |
|---|---|
| VAPWR / VSSA | 3.3 V analog supply, 3.0–3.6 V. All analog current (≤ 250 µA limit) is drawn here. |
| VDPWR / VSSD | 1.8 V digital supply, 1.62–1.98 V (digital macro, level-shifter low side). |

Power-up: the analog reset is held for 2^16 fs cycles after reset, and until `bias_ok` has been high for 256
consecutive cycles. Full-chip simulation covers a 1 µs VAPWR ramp (ff/125/3.6) and a 1 ms ramp at some corners; a
10 ms ramp of the full chip was never simulated. **A VDPWR ramp is the subject of the open C4 power-up finding**
(the `pwrok` detector asserts 40–90 mV before the level shifters are valid; see the [limits table](limits_table.md)).

Absolute limits (to be confirmed against the pad library): VAPWR ≤ 3.63 V; VDPWR ≤ 1.98 V; VIN±, VREF± from
VSSA − 0.3 V to VAPWR + 0.3 V; ≤ 4 mA per analog pad.

## Analog ports

| Port | Dir | Description |
|---|---|---|
| VIN+, VIN− | in | Differential input, sampled at fs (charge kicks at fs). Source impedance: R_src ≤ 1 kΩ without a board capacitor. |
| VREF+ | in | External reference, 1.0–2.048 V (2.048 V nominal). Only 2.048 V has been simulated. Board decap ≥ 100 nF, DC resistance ≤ 10 Ω per pin. |
| VREF− | in | Reference return (Kelvin to the sensor ground). Planned on a shared analog line; fallback: tied to VSSA inside the slot (then ground drop is a small gain error). |
| BIAS_EXT | in | Optional external bias current (2.5–10 µA design range, 5.35 µA nominal) that replaces the internal bias master current when `bias_sel` = 1. A fallback if the on-chip bias misbehaves on silicon. |
| AMON[1:0] | out (test) | DC monitors of the bias and CM reference. **Not part of the current design**: a version in development is in `results/test_structures/amon/` and does not pass its own checks yet. |

## Digital ports

| Port | Dir | Description |
|---|---|---|
| clk | in | Digital clock, 48 MHz nominal; fs = clk / divider |
| rst_n | in | Asynchronous reset, synchronous release |
| cfg_clk, cfg_dat, cfg_ld | in | Serial configuration write (order, N, fs divider, chop modes, boost, 3-bit trim, `rl`) |
| bias_sel | in | 0 = internal bias, 1 = BIAS_EXT; static, change only while rst_n is low |
| addr[2:0], bsel | in | Read word select (acc1 hi/lo, acc2 hi/lo, tag, status) and byte select |
| rd | in | Frame acknowledge |
| dbg | in | Debug bus select |
| spi_en, spi_sck, spi_cs_n | in | SPI read mode (mode 0, MSB first, read-only); MISO shares data[0] |
| data[7:0] | out | Read bus byte; debug signals in debug mode; data[0] = MISO in SPI mode |
| frame_ready, overrun | out | Frame status (frame_ready also acts as data-ready) |
| bias_ok | out (test) | Bias-good from the analog bias reference |
| y_raw | out (test) | Raw modulator bitstream |

The SPI read port and the byte-select bus are wrapper cells in `rtl/cz_wrapper/` (RTL only, see its README). The SPI clock
limit of 12 MHz is to be confirmed after layout.

## Reading a result (host side)

1. Read acc1, acc2 and the tag of a frame (byte bus or SPI).
2. u = (acc2 + 4·acc1) / (N(N−1)/2), normalised to VIN/VREF.
3. With system chop, combine the two frames of a chop pair (they carry opposite input polarity, so average after
   correcting the sign); drop frames the tag
   marks invalid (first pair after start-up, the frame after an overload, a boost toggle pair).
