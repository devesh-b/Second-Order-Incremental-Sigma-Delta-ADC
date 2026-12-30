v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {C6 bias reference, block diagram: how the bias current is made, stage by stage} 0 120 0 0 0.45 0.45 {}
T {picture only (not netlisted); generated from the STAGES assignment in gen/layouts/c6_bias_stages.py} 0 168 0 0 0.27 0.27 {}
L 8 60 300 620 300 {}
L 8 620 300 620 500 {}
L 8 620 500 60 500 {}
L 8 60 500 60 300 {}
T {STAGE 1  REFERENCE CORE} 72 314 0 0 0.38 0.38 {}
T {makes the reference current (PTAT + CTAT)} 72 350 0 0 0.28 0.28 {}
T {16 devices} 72 378 0 0 0.26 0.26 {}
L 8 80 400 380 400 {}
L 8 380 400 380 490 {}
L 8 380 490 80 490 {}
L 8 80 490 80 400 {}
T {AMPLIFIER} 92 410 0 0 0.3 0.3 {}
T {9 devices: forces V_A = V_B} 92 440 0 0 0.24 0.24 {}
L 8 900 300 1460 300 {}
L 8 1460 300 1460 500 {}
L 8 1460 500 900 500 {}
L 8 900 500 900 300 {}
T {STAGE 4  MASTER + CASCODE} 912 314 0 0 0.38 0.38 {}
T {trimmed master leg, stack makes vn / vnc} 912 350 0 0 0.28 0.28 {}
T {12 devices} 912 378 0 0 0.26 0.26 {}
L 8 1740 300 2220 300 {}
L 8 2220 300 2220 500 {}
L 8 2220 500 1740 500 {}
L 8 1740 500 1740 300 {}
T {STAGE 5  PORT CURRENTS} 1752 314 0 0 0.38 0.38 {}
T {sink mirrors + ibn source array} 1752 350 0 0 0.28 0.28 {}
T {37 devices} 1752 378 0 0 0.26 0.26 {}
L 4 620 400 900 400 {}
L 4 900 400 887 406 {}
L 4 900 400 887 394 {}
T {vg (the current as a gate voltage)} 650 366 0 0 0.28 0.28 {}
L 4 1460 400 1740 400 {}
L 4 1740 400 1727 406 {}
L 4 1740 400 1727 394 {}
T {vn, vnc (bias voltages)} 1480 366 0 0 0.28 0.28 {}
L 4 2220 330 2300 330 {}
L 4 2300 330 2287 336 {}
L 4 2300 330 2287 324 {}
T {ibtp: OTA1 tail, 2.357 uA} 2310 316 0 0 0.28 0.28 {}
L 4 2220 382 2300 382 {}
L 4 2300 382 2287 388 {}
L 4 2300 382 2287 376 {}
T {ibp: OTA1 loads, 1.475 uA} 2310 368 0 0 0.28 0.28 {}
L 4 2220 434 2300 434 {}
L 4 2300 434 2287 440 {}
L 4 2300 434 2287 428 {}
T {ivbl0: OTA1 clamps, 0.492 uA} 2310 420 0 0 0.28 0.28 {}
L 4 2220 486 2300 486 {}
L 4 2300 486 2287 492 {}
L 4 2300 486 2287 480 {}
T {ibn: OTA1 sinks (source port), 3.122 uA} 2310 472 0 0 0.28 0.28 {}
T {(base values, x2 in boost; DESIGN.md section 1)} 2310 540 0 0 0.24 0.24 {}
L 8 60 760 620 760 {}
L 8 620 760 620 960 {}
L 8 620 960 60 960 {}
L 8 60 960 60 760 {}
T {STAGE 2  START-UP} 72 774 0 0 0.38 0.38 {}
T {gets the loop out of the zero state} 72 810 0 0 0.28 0.28 {}
T {59 devices} 72 838 0 0 0.26 0.26 {}
L 8 900 760 1460 760 {}
L 8 1460 760 1460 960 {}
L 8 1460 960 900 960 {}
L 8 900 960 900 760 {}
T {STAGE 3  TRIM + BOOST CONTROL} 912 774 0 0 0.38 0.38 {}
T {level shifters + inverters} 912 810 0 0 0.28 0.28 {}
T {8 devices} 912 838 0 0 0.26 0.26 {}
L 4 1180 760 1180 500 {}
L 4 1180 500 1186 513 {}
L 4 1180 500 1174 513 {}
T {trim0_b..trim2_b, boost_b} 1195 600 0 0 0.28 0.28 {}
L 4 180 760 180 500 {}
L 4 180 500 186 513 {}
L 4 180 500 174 513 {}
T {kick into o1} 195 640 0 0 0.28 0.28 {}
L 4 420 500 420 760 {}
L 4 420 760 414 747 {}
L 4 420 760 426 747 {}
T {a, b, c, vg sensed} 435 640 0 0 0.28 0.28 {}
L 4 620 900 840 900 {}
L 4 840 900 827 906 {}
L 4 840 900 827 894 {}
T {ok = bias_ok, leaves to the chip} 650 866 0 0 0.28 0.28 {}
T {Inputs from the config logic: boost, trim[2:0] (1.8 V)} 900 1020 0 0 0.28 0.28 {}
L 4 1180 1010 1180 960 {}
L 4 1180 960 1186 973 {}
L 4 1180 960 1174 973 {}
T {start-up only matters at power-up; in steady state it draws almost nothing} 60 1020 0 0 0.26 0.26 {}
