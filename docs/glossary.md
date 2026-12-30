# Glossary

[← back to the docs index](README.md)

Plain definitions of the terms used in this repository. "The spec" is the project's design specification;
its main numbers are summarised in [specification.md](specification.md).

## Converter terms

| Term | Meaning |
|---|---|
| **ΣΔ (sigma-delta) modulator** | A loop of integrators and a coarse quantiser clocked much faster than the signal. The loop pushes the quantisation error to high frequencies ("noise shaping"), where averaging (decimation) removes it. |
| **Incremental ADC** | A ΣΔ converter that is reset before every conversion. Each result depends only on the input during that conversion, so it behaves like a standalone (Nyquist-rate) measurement and channels can be multiplexed between conversions. |
| **Order (second order)** | The number of integrators in the loop: two here. A first-order fallback mode bypasses the second integrator. For an incremental converter the leftover quantisation error then falls as 1/N² instead of 1/N. |
| **CIFB** | Cascade of Integrators with distributed FeedBack: the 1-bit DAC output is fed back into each integrator. |
| **c1, c2, k** | Loop coefficients, set by capacitor ratios: c1 = Cs1/Cint1 = 0.125, c2 = Cs2/Cint2 = 0.5, k = 0.5 (Ck2 = k·Cs2 = 0.25 pF). |
| **1-bit quantiser** | The comparator. It answers only "above or below zero", which makes the DAC inherently linear. |
| **Ratiometric** | The result is VIN/VREF. Drift of the reference cancels when the sensor is driven from the same reference. There is no on-chip voltage reference. |
| **N** | Clock cycles per conversion: 64, 256, 1024 or 4096. |
| **fs** | The modulator clock: 0.25–4 MHz, 2 MHz nominal, 4 MHz in fast (boost) mode. |
| **Frame / slot** | One conversion: N cycles plus the reset window (N + 2 cycles; N + 4 on a boost-up change and with the `rl` option). The digital macro stores acc1, acc2 and a tag word per frame. |
| **acc1, acc2** | The decimator: acc1 is the sum of the bits, acc2 the sum of acc1. The host forms u = (acc2 + 4·acc1)/(N(N−1)/2). |
| **Residue-corrected readout** | In simulation the leftover integrator-2 voltage x2[N] can be read and added, which removes the quantisation error. The chip has no such output; INL numbers from simulation use it. |
| **SPS** | Results per second. 3.75–240 SPS are reached by averaging frames in the host. |
| **FSR, ppm FSR** | Full-scale range, 2·VREF = 4.096 V differential. 1 ppm FSR is one millionth of it. The benches work in units of u = VIN/VREF, where FSR = 2. |
| **INL** | Integral nonlinearity: how far the transfer curve bends from a straight line, measured at the centres of the code bands against the end-point line. |
| **System chop / OTA chop** | System chop swaps the input pins between the two conversions of a pair; the host averages the pair, so offset and 1/f noise cancel. OTA chop flips OTA1's input inside the amplifier and is always used together with system chop. |
| **Boost** | A configuration bit that doubles the OTA bias currents for 4 MHz operation. It resets to 0 and changes only at a pair boundary. |
| **Trim, trim code** | A 3-bit code (0–7) that sets the bias current; the reset value is code 4 (100 binary), and a higher code gives more current. It is volatile: the host rewrites it after every reset. |

## Circuit terms

| Term | Meaning |
|---|---|
| **OTA** | Operational transconductance amplifier, the integrator amplifier. OTA1 is a fully differential folded cascode with a PMOS input pair; OTA2 is generated from the same cell with its own sizes. |
| **GBW, SR, PM, A0** | Gain-bandwidth, slew rate, phase margin, DC gain. |
| **β (beta)** | Feedback factor of an integrator, about Cint/(Cint + Cs + parasitics). |
| **CMFB** | Common-mode feedback: holds the average of the two OTA outputs at V_OCM. Switched-capacitor here. |
| **Virtual ground (vg)** | The OTA input node, held still by feedback so the sampled charge flows into Cint. Its leakage sets how long a slow (0.25 MHz) conversion can run. |
| **Bottom-plate sampling** | The switch on the capacitor's fixed side opens first, so the injected charge does not depend on the signal. |
| **φS, φI; early and late phases** | Sample and integrate phases. Early and late versions let the bottom-plate switches open first. |
| **Non-overlap gap g** | Dead time between phases so that two switches are never on together: g ≤ 0.025/fs. |
| **vocm, vicm, vscm** | Common-mode levels from the C5/C7 resistor string on VREF+: vocm 1.489 V (OTA output CM), vicm 1.210 V (input CM), vscm 1.024 V (short-mode CM). |
| **vocm_rst** | A buffered copy of vocm used only during reset (C10 buffer). The reset clamps dump their charge here instead of on vocm. |
| **A8, b2 tie, vclr** | A8: a transmission gate that shorts OTA1's two outputs in reset. b2 tie: connects the stage-2 sampling-cap bottom plates to vocm_rst in reset. vclr: a local clamp-reference node in each OTA. |
| **isl, rstb, rst_analog, rst_n** | rst_n is the chip reset pin. rst_analog is the digital macro's command to hold the integrators in reset. isl and rstb are the analog-side reset controls (isl: the island shunt that holds the virtual grounds). |
| **pwrok** | The VDPWR-good signal made by the detector in C4; the 1.8 V → 3.3 V level shifters are enabled by it. |
| **bias_ok, env, power-up detector** | bias_ok means the C6 bias is valid. env is the C6 "bias current valid" signal that also holds off the reset buffer at power-up. The power-up detector keeps the OTA tail off until the bias is real. |
| **Bank, bkon / bkoff** | The boost-only bias fingers in OTA1 and their two control ports, driven by C6. |
| **Level shifter** | Translates logic between the 1.8 V digital and the 3.3 V analog domain (`lsbuflv2hv` up, `lsbufhv2lv` down). |
| **Device stress limits** | 1.8 V devices on the 3.3 V supply must keep gate-oxide voltages and Vds ≤ 1.98 V sustained (judged as ≤ 1.981 V), ≤ 2.2 V for < 1 ns, and junctions ≤ 4.95 V. |

## Verification terms

| Term | Meaning |
|---|---|
| **Corner (e.g. ss/−40/3.0)** | Process corner / temperature in °C / analog supply VAPWR in V. tt typical, ss slow, ff fast, sf and fs mixed (NMOS/PMOS). ss_hh and ff_ll add resistor and capacitor corners. A fourth number, when present, is VDPWR. |
| **Gate** | A scripted check that prints ACCEPT or REJECT against a written limit and fails on missing data. |
| **Must-fail / broken copy** | A deliberately broken copy of the circuit that a gate must REJECT. It shows that the gate can fail. If it does not, the gate is **blind** to that fault. |
| **Gate B (in-loop INL)** | The transistor-level OTA inside the behavioural tier-1 loop at N 1024, scored by INL. "x1": OTA1 transistor, OTA2 behavioural; "x2": both transistor. |
| **Table INL** | INL computed by the behavioural model from the OTA's measured large-signal gain table. |
| **Tier 0 / tier 1** | Tier 0: the Python behavioural model (not included here). Tier 1: a behavioural SPICE modulator that can host transistor-level blocks (its deck generator is not included here). |
| **O0 / O1 / O2 (solver settings)** | Successively tighter ngspice accuracy settings. A result is converged when the O1 and O2 values agree within a stated tolerance; otherwise a third point (O3) is needed. |
| **Default / tight / tighter / tightrel solver sets** | Named ngspice option sets used for the full-chip memory runs (gmin, reltol, itl4, cshunt). The tight set (or tighter, option by option) is the judging set; the default set is reported. |
| **Memory test** | Back-to-back ±0.9 full-scale conversions; the result after an opposite-sign input minus the result after a same-sign input must be ≤ 1 ppm FSR. It shows whether the reset really clears the loop. |
| **Control pair / INVALID** | Two conversions with the same history, so their difference must be about zero (≤ 3 µV at N 16). If not, the run is INVALID: neither a pass nor a fail. |
| **x1 residue** | The integrator-1 voltage left after reset; limit r ≤ 1e-4 of VREF. |
| **nrst, `rl`** | nrst: reset length in fs cycles used in a bench (2 or 4). `rl`: a configuration bit that gives every conversion a 4-cycle reset. |
| **Rising-edge release** | The analog reset is released on the rising edge of the fs clock. Results from benches that released on the falling edge are older and superseded. |
| **Pre-bank / bank tree** | Full-chip netlists before and after the 26 Dec 2026 change in how the OTA1 boost bank is driven. |
| **Spot set** | The stated list of corners at which the full chip is run (see the main README). |
| **In development** | Work built and tested outside `design/`, not part of the current design (for example the test structures and the C4 update). |
| **Block table** | Dated tables (17 and 24 Dec 2026) of block-level results against their limits; some limits-table rows cite them. |
| **Judging rule** | The written rule that says how a measured number is compared with its limit (which solver set, which corner, which temperature). A row marked **CLOSED (judging rule)** was closed by fixing that rule, not by changing the circuit; its failing number stays recorded. |
| **Design record** | The project's written evaluation note for a run. Where it is the only source of a number, the limits table says so. |
| **Record keys in recorded files** | Some recorded scripts, plots and code comments carry short internal record keys (letters and numbers such as Dnnn, CL-nn, WO-nn, Sn). Nothing in this repository needs them. |
| **PEX, DRC, LVS** | Parasitic extraction from layout; design-rule check; layout-versus-schematic. None has been run on a full layout (there is none). The xschem LVS script that compared the schematics with the generator netlists is not included here. |
