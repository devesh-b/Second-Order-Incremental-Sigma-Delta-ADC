# Specification summary

[← back to the docs index](README.md)

The main numbers of the design specification, as of 29 Dec 2026. This page summarises them; the
[limits table](limits_table.md) gives every limit with its evidence.

## System

| Item | Value |
|---|---|
| Architecture | Fully differential, **second-order** CIFB incremental ΣΔ, 1-bit quantiser, discrete-time switched-capacitor; reset every conversion |
| Fallback | First-order mode (second integrator bypassed) |
| Loop coefficients | c1 = 0.125, c2 = 0.5, k = 0.5 |
| Capacitors (MIM `cap_mim_m3_1` only) | Cs1 0.5 pF, Cint1 4 pF, Cs2 0.5 pF, Cint2 1 pF, Ck2 0.25 pF |
| Clock fs | 0.25–4 MHz, nominal 2 MHz (divided from a 48 MHz digital clock) |
| N | 64, 256, 1024, 4096; precision modes use N 4096 |
| Output rate | one frame per N + 2 cycles: fs/(N+2), e.g. 2 MHz / 1026 ≈ 1.95 kSPS; 3.75–240 SPS by averaging frames |
| Reference | External, ratiometric only; VREF 2.048 V nominal, range 1.0–2.048 V. No on-chip voltage reference; on-chip bandgap-type bias current only |
| Supplies | VAPWR 3.3 V (3.0–3.6 V) analog; VDPWR 1.8 V (1.62–1.98 V) digital |
| Usable input range | ±0.9·VREF differential (±1.84 V at VREF 2.048 V); input common mode 0…VREF |
| Overload | An input of 1.0–1.1·VREF is not recovered inside the next frame. The frame after an overloaded frame is tagged invalid. A steady input of about 0.92–1.0·VREF flags every frame after the first, so that band returns no valid data |
| Temperature | −40…125 °C; the 0.25 MHz / N 4096 mode is rated −40…100 °C, and at 125 °C the 0.25 MHz mode is limited to N ≤ 256 (virtual-ground leakage) |
| Analog current | ≤ 250 µA in every mode, at every corner, after trim; stress worst case (trim code 5 plus 1 pF of extra wire) 255 µA |

## Accuracy targets (precision mode, fs ≥ 2 MHz, N 4096, system chop on, unless stated)

| Parameter | Limit | Evidence level today |
|---|---|---|
| Input-referred noise at 15 SPS | ≤ 2.5 µV rms (≤ 3.0 µV at 0.25 MHz, 125 °C) | model only |
| Input-referred noise at 240 SPS | ≤ 5 µV rms | model only |
| INL, precision | ≤ 20 ppm FSR | model only; transistor-level in-loop gate B at N 1024: see limits table |
| INL, fast mode (4 MHz) | ≤ 200 / 20 / 5 ppm at N 64 / 256 / 1024 | N 256 and N 1024 at tier 1; N 64 no data |
| Offset | ≤ 5 µV | model only |
| Gain error | ≤ 0.5 % (ratiometric, excludes the reference) | model only |
| CMRR | ≥ 100 dB with system chop (120 dB goal); ≥ 60 dB without | model / tier 1 only |
| Reset memory | ≤ 1 ppm FSR, at every N | full chip at a spot set |

INL is defined at the centre of each code band against the end-point line. In simulation it uses the
residue-corrected readout, which the chip does not offer; a single output code also carries the quantisation error of
its N, so on silicon INL is measured with averaging.

## Block limits (selection)

| Block | Parameter | Limit |
|---|---|---|
| OTA1, OTA2 | DC gain | A0 ≥ 80 dB; ≥ 75 dB for \|Vout,diff\| ≤ 1.4 V (boost: gain is a health row; boost is gated by table INL ≤ 3.7 ppm for OTA1 alone, ≤ 4.0 ppm with OTA2) |
| OTA1 | In-loop INL (gate B) | N 1024: ≤ 1.333 ppm at 2 MHz, ≤ 5 ppm at 4 MHz boost; converged at two solver settings |
| OTA1 | GBW, slew | loaded GBW ≥ 10 MHz base, ≥ 20 MHz boost; slew floor (SR − 3σ) ≥ 10.3 / 20.6 V/µs |
| OTA1 / OTA2 | Offset | OTA1 3σ ≤ 9 mV; OTA2 \|μ\| + 3σ ≤ 15 mV |
| OTA1, OTA2 | Device stress | 1.8 V devices: gate-oxide and Vds ≤ 1.98 V sustained, ≤ 2.2 V for < 1 ns, junctions ≤ 4.95 V, over power-up, reset, boost toggle and overload |
| Comparator | Offset; decision time; kickback | \|μ\| + 3σ ≤ 60 mV; < 68 ns at 2 MHz (< 34 ns at 4 MHz); ≤ 5 mV peak on x2, recovered to ≤ 0.5 mV within half the integrate phase |
| Input switches | Settling | (Ron + 500 Ω + R_src)(5 pF + Cs) ≤ 18.75 ns; Ron ≤ 1.5 kΩ including body effect |
| Clock phases | Non-overlap | g ≤ 0.025/fs at every corner, from an on-chip delay generator |
| C6 bias | Tempco; trim; own current | \|ΔI/I\| ≤ 3.5 % over −40…125 °C; 3-bit trim, step ≤ 6 %, residual ≤ ±3 %; own current ≤ 6.5 µA |
| Reset | Residue; memory | x1 residue ≤ 1e-4; memory ≤ 1 ppm FSR (control pair ≤ 3 µV) |
| C10 reset buffer | Accuracy; stability; peak | deviation from the corner's nominal within 7 mV; PM ≥ 35° and overshoot ≤ 30 %; V(vocm_rst) ≤ 2.5 V at power-up and boost toggles |
| Virtual ground | Leakage per node | ≤ 20 pA at ff/100/3.6 (0.25 MHz, N 4096); ≤ 260 pA at ff/125/3.6 (0.25 MHz limited to N ≤ 256 at 125 °C) |
| Capacitors | Matching | Cs+/Cs− ≤ 0.75 % 3σ; Cp,top ≤ 20 fF per side |

Known un-simulated risks named by the spec: the SKY130 MIM model has no voltage coefficient and no bottom-plate
parasitic, so capacitor non-linearity and Cp appear only after layout or on silicon; digital-to-analog substrate
coupling inside the block is not simulated.
