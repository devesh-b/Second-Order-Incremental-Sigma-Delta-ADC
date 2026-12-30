v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N -440 0 -400 0 {lab=vdd}
C {iopin.sym} -440 0 0 0 {name=p0 lab=vdd}
C {lab_pin.sym} -400 0 0 0 {name=lp0 lab=vdd}
N -440 40 -400 40 {lab=vss}
C {iopin.sym} -440 40 0 0 {name=p1 lab=vss}
C {lab_pin.sym} -400 40 0 0 {name=lp1 lab=vss}
N -440 80 -400 80 {lab=vdl}
C {iopin.sym} -440 80 0 0 {name=p2 lab=vdl}
C {lab_pin.sym} -400 80 0 0 {name=lp2 lab=vdl}
N -440 120 -400 120 {lab=boost}
C {iopin.sym} -440 120 0 0 {name=p3 lab=boost}
C {lab_pin.sym} -400 120 0 0 {name=lp3 lab=boost}
N -440 160 -400 160 {lab=trim0}
C {iopin.sym} -440 160 0 0 {name=p4 lab=trim0}
C {lab_pin.sym} -400 160 0 0 {name=lp4 lab=trim0}
N -440 200 -400 200 {lab=trim1}
C {iopin.sym} -440 200 0 0 {name=p5 lab=trim1}
C {lab_pin.sym} -400 200 0 0 {name=lp5 lab=trim1}
N -440 240 -400 240 {lab=trim2}
C {iopin.sym} -440 240 0 0 {name=p6 lab=trim2}
C {lab_pin.sym} -400 240 0 0 {name=lp6 lab=trim2}
N -440 280 -400 280 {lab=ibtp}
C {iopin.sym} -440 280 0 0 {name=p7 lab=ibtp}
C {lab_pin.sym} -400 280 0 0 {name=lp7 lab=ibtp}
N -440 320 -400 320 {lab=ibn}
C {iopin.sym} -440 320 0 0 {name=p8 lab=ibn}
C {lab_pin.sym} -400 320 0 0 {name=lp8 lab=ibn}
N -440 360 -400 360 {lab=ibp}
C {iopin.sym} -440 360 0 0 {name=p9 lab=ibp}
C {lab_pin.sym} -400 360 0 0 {name=lp9 lab=ibp}
N -440 400 -400 400 {lab=ivbl0}
C {iopin.sym} -440 400 0 0 {name=p10 lab=ivbl0}
C {lab_pin.sym} -400 400 0 0 {name=lp10 lab=ivbl0}
N -440 440 -400 440 {lab=boost_h}
C {iopin.sym} -440 440 0 0 {name=p11 lab=boost_h}
C {lab_pin.sym} -400 440 0 0 {name=lp11 lab=boost_h}
N -440 480 -400 480 {lab=boost_b}
C {iopin.sym} -440 480 0 0 {name=p12 lab=boost_b}
C {lab_pin.sym} -400 480 0 0 {name=lp12 lab=boost_b}
N -440 520 -400 520 {lab=ok}
C {iopin.sym} -440 520 0 0 {name=p13 lab=ok}
C {lab_pin.sym} -400 520 0 0 {name=lp13 lab=ok}
N -440 560 -400 560 {lab=env}
C {iopin.sym} -440 560 0 0 {name=p14 lab=env}
C {lab_pin.sym} -400 560 0 0 {name=lp14 lab=env}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 60 0 0 {name=m1 L=20 W=0.42 nf=1 mult=17 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 90 140 90 {lab=a}
C {lab_pin.sym} 140 90 0 0 {name=l1 lab=a}
N 80 60 60 60 {lab=vg}
C {lab_pin.sym} 60 60 0 0 {name=l2 lab=vg}
N 120 30 140 30 {lab=vdd}
C {lab_pin.sym} 140 30 0 0 {name=l3 lab=vdd}
N 120 60 140 60 {lab=vdd}
C {lab_pin.sym} 140 60 0 0 {name=l4 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 220 0 0 {name=m2 L=20 W=0.42 nf=1 mult=17 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 250 140 250 {lab=b}
C {lab_pin.sym} 140 250 0 0 {name=l5 lab=b}
N 80 220 60 220 {lab=vg}
C {lab_pin.sym} 60 220 0 0 {name=l6 lab=vg}
N 120 190 140 190 {lab=vdd}
C {lab_pin.sym} 140 190 0 0 {name=l7 lab=vdd}
N 120 220 140 220 {lab=vdd}
C {lab_pin.sym} 140 220 0 0 {name=l8 lab=vdd}
C {sky130_fd_pr/pnp_05v5.sym} 100 380 0 0 {name=q1 model=pnp_05v5_W3p40L3p40 m=1 spiceprefix=X}
N 120 410 140 410 {lab=vss}
C {lab_pin.sym} 140 410 0 0 {name=l9 lab=vss}
N 80 380 60 380 {lab=vss}
C {lab_pin.sym} 60 380 0 0 {name=l10 lab=vss}
N 120 350 140 350 {lab=a}
C {lab_pin.sym} 140 350 0 0 {name=l11 lab=a}
C {sky130_fd_pr/pnp_05v5.sym} 100 540 0 0 {name=q2 model=pnp_05v5_W3p40L3p40 m=8 spiceprefix=X}
N 120 570 140 570 {lab=vss}
C {lab_pin.sym} 140 570 0 0 {name=l12 lab=vss}
N 80 540 60 540 {lab=vss}
C {lab_pin.sym} 60 540 0 0 {name=l13 lab=vss}
N 120 510 140 510 {lab=c}
C {lab_pin.sym} 140 510 0 0 {name=l14 lab=c}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 100 700 0 0 {name=r1 L=144.8 mult=1 model=res_xhigh_po_0p69 spiceprefix=X}
N 100 670 100 650 {lab=b}
C {lab_pin.sym} 100 650 0 0 {name=l15 lab=b}
N 100 730 100 750 {lab=c}
C {lab_pin.sym} 100 750 0 0 {name=l16 lab=c}
N 80 700 60 700 {lab=vss}
C {lab_pin.sym} 60 700 0 0 {name=l17 lab=vss}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 100 860 0 0 {name=r2a L=354.8 mult=1 model=res_xhigh_po_0p69 spiceprefix=X}
N 100 830 100 810 {lab=a}
C {lab_pin.sym} 100 810 0 0 {name=l18 lab=a}
N 100 890 100 910 {lab=vss}
C {lab_pin.sym} 100 910 0 0 {name=l19 lab=vss}
N 80 860 60 860 {lab=vss}
C {lab_pin.sym} 60 860 0 0 {name=l20 lab=vss}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 100 1020 0 0 {name=r2b L=354.8 mult=1 model=res_xhigh_po_0p69 spiceprefix=X}
N 100 990 100 970 {lab=b}
C {lab_pin.sym} 100 970 0 0 {name=l21 lab=b}
N 100 1050 100 1070 {lab=vss}
C {lab_pin.sym} 100 1070 0 0 {name=l22 lab=vss}
N 80 1020 60 1020 {lab=vss}
C {lab_pin.sym} 60 1020 0 0 {name=l23 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 1180 0 0 {name=mt L=20 W=0.42 nf=1 mult=8 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 1210 140 1210 {lab=t}
C {lab_pin.sym} 140 1210 0 0 {name=l24 lab=t}
N 80 1180 60 1180 {lab=vg}
C {lab_pin.sym} 60 1180 0 0 {name=l25 lab=vg}
N 120 1150 140 1150 {lab=vdd}
C {lab_pin.sym} 140 1150 0 0 {name=l26 lab=vdd}
N 120 1180 140 1180 {lab=vdd}
C {lab_pin.sym} 140 1180 0 0 {name=l27 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 1340 0 0 {name=ma L=4 W=4 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 1370 140 1370 {lab=n1}
C {lab_pin.sym} 140 1370 0 0 {name=l28 lab=n1}
N 80 1340 60 1340 {lab=a}
C {lab_pin.sym} 60 1340 0 0 {name=l29 lab=a}
N 120 1310 140 1310 {lab=t}
C {lab_pin.sym} 140 1310 0 0 {name=l30 lab=t}
N 120 1340 140 1340 {lab=t}
C {lab_pin.sym} 140 1340 0 0 {name=l31 lab=t}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 1500 0 0 {name=mb L=4 W=8 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 1530 140 1530 {lab=o1}
C {lab_pin.sym} 140 1530 0 0 {name=l32 lab=o1}
N 80 1500 60 1500 {lab=b}
C {lab_pin.sym} 60 1500 0 0 {name=l33 lab=b}
N 120 1470 140 1470 {lab=t}
C {lab_pin.sym} 140 1470 0 0 {name=l34 lab=t}
N 120 1500 140 1500 {lab=t}
C {lab_pin.sym} 140 1500 0 0 {name=l35 lab=t}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 1660 0 0 {name=ml1 L=8 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 1630 140 1630 {lab=n1}
C {lab_pin.sym} 140 1630 0 0 {name=l36 lab=n1}
N 80 1660 60 1660 {lab=n1}
C {lab_pin.sym} 60 1660 0 0 {name=l37 lab=n1}
N 120 1690 140 1690 {lab=vss}
C {lab_pin.sym} 140 1690 0 0 {name=l38 lab=vss}
N 120 1660 140 1660 {lab=vss}
C {lab_pin.sym} 140 1660 0 0 {name=l39 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 1820 0 0 {name=ml2 L=8 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 1790 140 1790 {lab=o1}
C {lab_pin.sym} 140 1790 0 0 {name=l40 lab=o1}
N 80 1820 60 1820 {lab=n1}
C {lab_pin.sym} 60 1820 0 0 {name=l41 lab=n1}
N 120 1850 140 1850 {lab=vss}
C {lab_pin.sym} 140 1850 0 0 {name=l42 lab=vss}
N 120 1820 140 1820 {lab=vss}
C {lab_pin.sym} 140 1820 0 0 {name=l43 lab=vss}
C {capa.sym} 100 1980 0 0 {name=Cc value=3e-12 m=1}
N 100 1950 100 1930 {lab=o1}
C {lab_pin.sym} 100 1930 0 0 {name=l44 lab=o1}
N 100 2010 100 2030 {lab=vss}
C {lab_pin.sym} 100 2030 0 0 {name=l45 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 2140 0 0 {name=m5 L=8 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 2110 140 2110 {lab=vg}
C {lab_pin.sym} 140 2110 0 0 {name=l46 lab=vg}
N 80 2140 60 2140 {lab=o1}
C {lab_pin.sym} 60 2140 0 0 {name=l47 lab=o1}
N 120 2170 140 2170 {lab=vss}
C {lab_pin.sym} 140 2170 0 0 {name=l48 lab=vss}
N 120 2140 140 2140 {lab=vss}
C {lab_pin.sym} 140 2140 0 0 {name=l49 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 2300 0 0 {name=m6 L=20 W=0.42 nf=1 mult=8 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 2330 140 2330 {lab=vg}
C {lab_pin.sym} 140 2330 0 0 {name=l50 lab=vg}
N 80 2300 60 2300 {lab=vg}
C {lab_pin.sym} 60 2300 0 0 {name=l51 lab=vg}
N 120 2270 140 2270 {lab=vdd}
C {lab_pin.sym} 140 2270 0 0 {name=l52 lab=vdd}
N 120 2300 140 2300 {lab=vdd}
C {lab_pin.sym} 140 2300 0 0 {name=l53 lab=vdd}
C {capa.sym} 100 2460 0 0 {name=Cvg value=1e-12 m=1}
N 100 2430 100 2410 {lab=vg}
C {lab_pin.sym} 100 2410 0 0 {name=l54 lab=vg}
N 100 2490 100 2510 {lab=vdd}
C {lab_pin.sym} 100 2510 0 0 {name=l55 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 2620 0 0 {name=lk0 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 2650 140 2650 {lab=l1}
C {lab_pin.sym} 140 2650 0 0 {name=l56 lab=l1}
N 80 2620 60 2620 {lab=vss}
C {lab_pin.sym} 60 2620 0 0 {name=l57 lab=vss}
N 120 2590 140 2590 {lab=vdd}
C {lab_pin.sym} 140 2590 0 0 {name=l58 lab=vdd}
N 120 2620 140 2620 {lab=vdd}
C {lab_pin.sym} 140 2620 0 0 {name=l59 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 2780 0 0 {name=lk1 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 2810 140 2810 {lab=l2}
C {lab_pin.sym} 140 2810 0 0 {name=l60 lab=l2}
N 80 2780 60 2780 {lab=vss}
C {lab_pin.sym} 60 2780 0 0 {name=l61 lab=vss}
N 120 2750 140 2750 {lab=l1}
C {lab_pin.sym} 140 2750 0 0 {name=l62 lab=l1}
N 120 2780 140 2780 {lab=vdd}
C {lab_pin.sym} 140 2780 0 0 {name=l63 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 2940 0 0 {name=lk2 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 2970 140 2970 {lab=l3}
C {lab_pin.sym} 140 2970 0 0 {name=l64 lab=l3}
N 80 2940 60 2940 {lab=vss}
C {lab_pin.sym} 60 2940 0 0 {name=l65 lab=vss}
N 120 2910 140 2910 {lab=l2}
C {lab_pin.sym} 140 2910 0 0 {name=l66 lab=l2}
N 120 2940 140 2940 {lab=vdd}
C {lab_pin.sym} 140 2940 0 0 {name=l67 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 60 0 0 {name=lk3 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 90 540 90 {lab=l4}
C {lab_pin.sym} 540 90 0 0 {name=l68 lab=l4}
N 480 60 460 60 {lab=vss}
C {lab_pin.sym} 460 60 0 0 {name=l69 lab=vss}
N 520 30 540 30 {lab=l3}
C {lab_pin.sym} 540 30 0 0 {name=l70 lab=l3}
N 520 60 540 60 {lab=vdd}
C {lab_pin.sym} 540 60 0 0 {name=l71 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 220 0 0 {name=lk4 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 250 540 250 {lab=l5}
C {lab_pin.sym} 540 250 0 0 {name=l72 lab=l5}
N 480 220 460 220 {lab=vss}
C {lab_pin.sym} 460 220 0 0 {name=l73 lab=vss}
N 520 190 540 190 {lab=l4}
C {lab_pin.sym} 540 190 0 0 {name=l74 lab=l4}
N 520 220 540 220 {lab=vdd}
C {lab_pin.sym} 540 220 0 0 {name=l75 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 380 0 0 {name=lk5 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 410 540 410 {lab=l6}
C {lab_pin.sym} 540 410 0 0 {name=l76 lab=l6}
N 480 380 460 380 {lab=vss}
C {lab_pin.sym} 460 380 0 0 {name=l77 lab=vss}
N 520 350 540 350 {lab=l5}
C {lab_pin.sym} 540 350 0 0 {name=l78 lab=l5}
N 520 380 540 380 {lab=vdd}
C {lab_pin.sym} 540 380 0 0 {name=l79 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 540 0 0 {name=lk6 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 570 540 570 {lab=l7}
C {lab_pin.sym} 540 570 0 0 {name=l80 lab=l7}
N 480 540 460 540 {lab=vss}
C {lab_pin.sym} 460 540 0 0 {name=l81 lab=vss}
N 520 510 540 510 {lab=l6}
C {lab_pin.sym} 540 510 0 0 {name=l82 lab=l6}
N 520 540 540 540 {lab=vdd}
C {lab_pin.sym} 540 540 0 0 {name=l83 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 700 0 0 {name=lk7 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 730 540 730 {lab=tsu}
C {lab_pin.sym} 540 730 0 0 {name=l84 lab=tsu}
N 480 700 460 700 {lab=vss}
C {lab_pin.sym} 460 700 0 0 {name=l85 lab=vss}
N 520 670 540 670 {lab=l7}
C {lab_pin.sym} 540 670 0 0 {name=l86 lab=l7}
N 520 700 540 700 {lab=vdd}
C {lab_pin.sym} 540 700 0 0 {name=l87 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 860 0 0 {name=mk L=4 W=2.1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 830 540 830 {lab=tsu}
C {lab_pin.sym} 540 830 0 0 {name=l88 lab=tsu}
N 480 860 460 860 {lab=vn}
C {lab_pin.sym} 460 860 0 0 {name=l89 lab=vn}
N 520 890 540 890 {lab=vss}
C {lab_pin.sym} 540 890 0 0 {name=l90 lab=vss}
N 520 860 540 860 {lab=vss}
C {lab_pin.sym} 540 860 0 0 {name=l91 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 1020 0 0 {name=mct L=20 W=0.42 nf=1 mult=8 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 1050 540 1050 {lab=tc}
C {lab_pin.sym} 540 1050 0 0 {name=l92 lab=tc}
N 480 1020 460 1020 {lab=vg}
C {lab_pin.sym} 460 1020 0 0 {name=l93 lab=vg}
N 520 990 540 990 {lab=vdd}
C {lab_pin.sym} 540 990 0 0 {name=l94 lab=vdd}
N 520 1020 540 1020 {lab=vdd}
C {lab_pin.sym} 540 1020 0 0 {name=l95 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 1180 0 0 {name=mcc L=4 W=4 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 1210 540 1210 {lab=q}
C {lab_pin.sym} 540 1210 0 0 {name=l96 lab=q}
N 480 1180 460 1180 {lab=c}
C {lab_pin.sym} 460 1180 0 0 {name=l97 lab=c}
N 520 1150 540 1150 {lab=tc}
C {lab_pin.sym} 540 1150 0 0 {name=l98 lab=tc}
N 520 1180 540 1180 {lab=tc}
C {lab_pin.sym} 540 1180 0 0 {name=l99 lab=tc}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 1340 0 0 {name=mcb L=4 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 1370 540 1370 {lab=n2}
C {lab_pin.sym} 540 1370 0 0 {name=l100 lab=n2}
N 480 1340 460 1340 {lab=b}
C {lab_pin.sym} 460 1340 0 0 {name=l101 lab=b}
N 520 1310 540 1310 {lab=tc}
C {lab_pin.sym} 540 1310 0 0 {name=l102 lab=tc}
N 520 1340 540 1340 {lab=tc}
C {lab_pin.sym} 540 1340 0 0 {name=l103 lab=tc}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 1500 0 0 {name=ml3 L=8 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 1470 540 1470 {lab=n2}
C {lab_pin.sym} 540 1470 0 0 {name=l104 lab=n2}
N 480 1500 460 1500 {lab=n2}
C {lab_pin.sym} 460 1500 0 0 {name=l105 lab=n2}
N 520 1530 540 1530 {lab=vss}
C {lab_pin.sym} 540 1530 0 0 {name=l106 lab=vss}
N 520 1500 540 1500 {lab=vss}
C {lab_pin.sym} 540 1500 0 0 {name=l107 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 1660 0 0 {name=ml4 L=8 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 1630 540 1630 {lab=q}
C {lab_pin.sym} 540 1630 0 0 {name=l108 lab=q}
N 480 1660 460 1660 {lab=n2}
C {lab_pin.sym} 460 1660 0 0 {name=l109 lab=n2}
N 520 1690 540 1690 {lab=vss}
C {lab_pin.sym} 540 1690 0 0 {name=l110 lab=vss}
N 520 1660 540 1660 {lab=vss}
C {lab_pin.sym} 540 1660 0 0 {name=l111 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 1820 0 0 {name=mqd L=1 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 1790 540 1790 {lab=q}
C {lab_pin.sym} 540 1790 0 0 {name=l112 lab=q}
N 480 1820 460 1820 {lab=tsu}
C {lab_pin.sym} 460 1820 0 0 {name=l113 lab=tsu}
N 520 1850 540 1850 {lab=vss}
C {lab_pin.sym} 540 1850 0 0 {name=l114 lab=vss}
N 520 1820 540 1820 {lab=vss}
C {lab_pin.sym} 540 1820 0 0 {name=l115 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 1980 0 0 {name=mhy1 L=20 W=0.42 nf=1 mult=4 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 2010 540 2010 {lab=hy}
C {lab_pin.sym} 540 2010 0 0 {name=l116 lab=hy}
N 480 1980 460 1980 {lab=vg}
C {lab_pin.sym} 460 1980 0 0 {name=l117 lab=vg}
N 520 1950 540 1950 {lab=vdd}
C {lab_pin.sym} 540 1950 0 0 {name=l118 lab=vdd}
N 520 1980 540 1980 {lab=vdd}
C {lab_pin.sym} 540 1980 0 0 {name=l119 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 2140 0 0 {name=mhy2 L=1 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 2170 540 2170 {lab=q}
C {lab_pin.sym} 540 2170 0 0 {name=l120 lab=q}
N 480 2140 460 2140 {lab=sua}
C {lab_pin.sym} 460 2140 0 0 {name=l121 lab=sua}
N 520 2110 540 2110 {lab=hy}
C {lab_pin.sym} 540 2110 0 0 {name=l122 lab=hy}
N 520 2140 540 2140 {lab=vdd}
C {lab_pin.sym} 540 2140 0 0 {name=l123 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 2300 0 0 {name=i1p L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 2330 540 2330 {lab=sua}
C {lab_pin.sym} 540 2330 0 0 {name=l124 lab=sua}
N 480 2300 460 2300 {lab=q}
C {lab_pin.sym} 460 2300 0 0 {name=l125 lab=q}
N 520 2270 540 2270 {lab=vdd}
C {lab_pin.sym} 540 2270 0 0 {name=l126 lab=vdd}
N 520 2300 540 2300 {lab=vdd}
C {lab_pin.sym} 540 2300 0 0 {name=l127 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 2460 0 0 {name=i1n L=1 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 2430 540 2430 {lab=sua}
C {lab_pin.sym} 540 2430 0 0 {name=l128 lab=sua}
N 480 2460 460 2460 {lab=q}
C {lab_pin.sym} 460 2460 0 0 {name=l129 lab=q}
N 520 2490 540 2490 {lab=vss}
C {lab_pin.sym} 540 2490 0 0 {name=l130 lab=vss}
N 520 2460 540 2460 {lab=vss}
C {lab_pin.sym} 540 2460 0 0 {name=l131 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 2620 0 0 {name=i2p L=1 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 2650 540 2650 {lab=okc}
C {lab_pin.sym} 540 2650 0 0 {name=l132 lab=okc}
N 480 2620 460 2620 {lab=sua}
C {lab_pin.sym} 460 2620 0 0 {name=l133 lab=sua}
N 520 2590 540 2590 {lab=vdd}
C {lab_pin.sym} 540 2590 0 0 {name=l134 lab=vdd}
N 520 2620 540 2620 {lab=vdd}
C {lab_pin.sym} 540 2620 0 0 {name=l135 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 2780 0 0 {name=i2n L=1 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 2750 540 2750 {lab=okc}
C {lab_pin.sym} 540 2750 0 0 {name=l136 lab=okc}
N 480 2780 460 2780 {lab=sua}
C {lab_pin.sym} 460 2780 0 0 {name=l137 lab=sua}
N 520 2810 540 2810 {lab=vss}
C {lab_pin.sym} 540 2810 0 0 {name=l138 lab=vss}
N 520 2780 540 2780 {lab=vss}
C {lab_pin.sym} 540 2780 0 0 {name=l139 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 2940 0 0 {name=mkp L=1 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 2970 540 2970 {lab=kr0}
C {lab_pin.sym} 540 2970 0 0 {name=l140 lab=kr0}
N 480 2940 460 2940 {lab=okc}
C {lab_pin.sym} 460 2940 0 0 {name=l141 lab=okc}
N 520 2910 540 2910 {lab=vdd}
C {lab_pin.sym} 540 2910 0 0 {name=l142 lab=vdd}
N 520 2940 540 2940 {lab=vdd}
C {lab_pin.sym} 540 2940 0 0 {name=l143 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 60 0 0 {name=kd0 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 90 940 90 {lab=r1}
C {lab_pin.sym} 940 90 0 0 {name=l144 lab=r1}
N 880 60 860 60 {lab=vss}
C {lab_pin.sym} 860 60 0 0 {name=l145 lab=vss}
N 920 30 940 30 {lab=kr0}
C {lab_pin.sym} 940 30 0 0 {name=l146 lab=kr0}
N 920 60 940 60 {lab=vdd}
C {lab_pin.sym} 940 60 0 0 {name=l147 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 220 0 0 {name=kd1 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 250 940 250 {lab=r2}
C {lab_pin.sym} 940 250 0 0 {name=l148 lab=r2}
N 880 220 860 220 {lab=vss}
C {lab_pin.sym} 860 220 0 0 {name=l149 lab=vss}
N 920 190 940 190 {lab=r1}
C {lab_pin.sym} 940 190 0 0 {name=l150 lab=r1}
N 920 220 940 220 {lab=vdd}
C {lab_pin.sym} 940 220 0 0 {name=l151 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 380 0 0 {name=kd2 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 410 940 410 {lab=r3}
C {lab_pin.sym} 940 410 0 0 {name=l152 lab=r3}
N 880 380 860 380 {lab=vss}
C {lab_pin.sym} 860 380 0 0 {name=l153 lab=vss}
N 920 350 940 350 {lab=r2}
C {lab_pin.sym} 940 350 0 0 {name=l154 lab=r2}
N 920 380 940 380 {lab=vdd}
C {lab_pin.sym} 940 380 0 0 {name=l155 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 540 0 0 {name=kd3 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 570 940 570 {lab=r4}
C {lab_pin.sym} 940 570 0 0 {name=l156 lab=r4}
N 880 540 860 540 {lab=vss}
C {lab_pin.sym} 860 540 0 0 {name=l157 lab=vss}
N 920 510 940 510 {lab=r3}
C {lab_pin.sym} 940 510 0 0 {name=l158 lab=r3}
N 920 540 940 540 {lab=vdd}
C {lab_pin.sym} 940 540 0 0 {name=l159 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 700 0 0 {name=kd4 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 730 940 730 {lab=r5}
C {lab_pin.sym} 940 730 0 0 {name=l160 lab=r5}
N 880 700 860 700 {lab=vss}
C {lab_pin.sym} 860 700 0 0 {name=l161 lab=vss}
N 920 670 940 670 {lab=r4}
C {lab_pin.sym} 940 670 0 0 {name=l162 lab=r4}
N 920 700 940 700 {lab=vdd}
C {lab_pin.sym} 940 700 0 0 {name=l163 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 860 0 0 {name=kd5 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 890 940 890 {lab=r6}
C {lab_pin.sym} 940 890 0 0 {name=l164 lab=r6}
N 880 860 860 860 {lab=vss}
C {lab_pin.sym} 860 860 0 0 {name=l165 lab=vss}
N 920 830 940 830 {lab=r5}
C {lab_pin.sym} 940 830 0 0 {name=l166 lab=r5}
N 920 860 940 860 {lab=vdd}
C {lab_pin.sym} 940 860 0 0 {name=l167 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 1020 0 0 {name=kd6 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 1050 940 1050 {lab=r7}
C {lab_pin.sym} 940 1050 0 0 {name=l168 lab=r7}
N 880 1020 860 1020 {lab=vss}
C {lab_pin.sym} 860 1020 0 0 {name=l169 lab=vss}
N 920 990 940 990 {lab=r6}
C {lab_pin.sym} 940 990 0 0 {name=l170 lab=r6}
N 920 1020 940 1020 {lab=vdd}
C {lab_pin.sym} 940 1020 0 0 {name=l171 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 1180 0 0 {name=kd7 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 1210 940 1210 {lab=r8}
C {lab_pin.sym} 940 1210 0 0 {name=l172 lab=r8}
N 880 1180 860 1180 {lab=vss}
C {lab_pin.sym} 860 1180 0 0 {name=l173 lab=vss}
N 920 1150 940 1150 {lab=r7}
C {lab_pin.sym} 940 1150 0 0 {name=l174 lab=r7}
N 920 1180 940 1180 {lab=vdd}
C {lab_pin.sym} 940 1180 0 0 {name=l175 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 1340 0 0 {name=kd8 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 1370 940 1370 {lab=r9}
C {lab_pin.sym} 940 1370 0 0 {name=l176 lab=r9}
N 880 1340 860 1340 {lab=vss}
C {lab_pin.sym} 860 1340 0 0 {name=l177 lab=vss}
N 920 1310 940 1310 {lab=r8}
C {lab_pin.sym} 940 1310 0 0 {name=l178 lab=r8}
N 920 1340 940 1340 {lab=vdd}
C {lab_pin.sym} 940 1340 0 0 {name=l179 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 1500 0 0 {name=kd9 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 1530 940 1530 {lab=r10}
C {lab_pin.sym} 940 1530 0 0 {name=l180 lab=r10}
N 880 1500 860 1500 {lab=vss}
C {lab_pin.sym} 860 1500 0 0 {name=l181 lab=vss}
N 920 1470 940 1470 {lab=r9}
C {lab_pin.sym} 940 1470 0 0 {name=l182 lab=r9}
N 920 1500 940 1500 {lab=vdd}
C {lab_pin.sym} 940 1500 0 0 {name=l183 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 1660 0 0 {name=kd10 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 1690 940 1690 {lab=r11}
C {lab_pin.sym} 940 1690 0 0 {name=l184 lab=r11}
N 880 1660 860 1660 {lab=vss}
C {lab_pin.sym} 860 1660 0 0 {name=l185 lab=vss}
N 920 1630 940 1630 {lab=r10}
C {lab_pin.sym} 940 1630 0 0 {name=l186 lab=r10}
N 920 1660 940 1660 {lab=vdd}
C {lab_pin.sym} 940 1660 0 0 {name=l187 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 1820 0 0 {name=kd11 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 1850 940 1850 {lab=r12}
C {lab_pin.sym} 940 1850 0 0 {name=l188 lab=r12}
N 880 1820 860 1820 {lab=vss}
C {lab_pin.sym} 860 1820 0 0 {name=l189 lab=vss}
N 920 1790 940 1790 {lab=r11}
C {lab_pin.sym} 940 1790 0 0 {name=l190 lab=r11}
N 920 1820 940 1820 {lab=vdd}
C {lab_pin.sym} 940 1820 0 0 {name=l191 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 1980 0 0 {name=kd12 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 2010 940 2010 {lab=r13}
C {lab_pin.sym} 940 2010 0 0 {name=l192 lab=r13}
N 880 1980 860 1980 {lab=vss}
C {lab_pin.sym} 860 1980 0 0 {name=l193 lab=vss}
N 920 1950 940 1950 {lab=r12}
C {lab_pin.sym} 940 1950 0 0 {name=l194 lab=r12}
N 920 1980 940 1980 {lab=vdd}
C {lab_pin.sym} 940 1980 0 0 {name=l195 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 2140 0 0 {name=kd13 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 2170 940 2170 {lab=r14}
C {lab_pin.sym} 940 2170 0 0 {name=l196 lab=r14}
N 880 2140 860 2140 {lab=vss}
C {lab_pin.sym} 860 2140 0 0 {name=l197 lab=vss}
N 920 2110 940 2110 {lab=r13}
C {lab_pin.sym} 940 2110 0 0 {name=l198 lab=r13}
N 920 2140 940 2140 {lab=vdd}
C {lab_pin.sym} 940 2140 0 0 {name=l199 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 2300 0 0 {name=kd14 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 2330 940 2330 {lab=r15}
C {lab_pin.sym} 940 2330 0 0 {name=l200 lab=r15}
N 880 2300 860 2300 {lab=vss}
C {lab_pin.sym} 860 2300 0 0 {name=l201 lab=vss}
N 920 2270 940 2270 {lab=r14}
C {lab_pin.sym} 940 2270 0 0 {name=l202 lab=r14}
N 920 2300 940 2300 {lab=vdd}
C {lab_pin.sym} 940 2300 0 0 {name=l203 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 2460 0 0 {name=kd15 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 2490 940 2490 {lab=r16}
C {lab_pin.sym} 940 2490 0 0 {name=l204 lab=r16}
N 880 2460 860 2460 {lab=vss}
C {lab_pin.sym} 860 2460 0 0 {name=l205 lab=vss}
N 920 2430 940 2430 {lab=r15}
C {lab_pin.sym} 940 2430 0 0 {name=l206 lab=r15}
N 920 2460 940 2460 {lab=vdd}
C {lab_pin.sym} 940 2460 0 0 {name=l207 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 2620 0 0 {name=kd16 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 2650 940 2650 {lab=r17}
C {lab_pin.sym} 940 2650 0 0 {name=l208 lab=r17}
N 880 2620 860 2620 {lab=vss}
C {lab_pin.sym} 860 2620 0 0 {name=l209 lab=vss}
N 920 2590 940 2590 {lab=r16}
C {lab_pin.sym} 940 2590 0 0 {name=l210 lab=r16}
N 920 2620 940 2620 {lab=vdd}
C {lab_pin.sym} 940 2620 0 0 {name=l211 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 2780 0 0 {name=kd17 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 2810 940 2810 {lab=r18}
C {lab_pin.sym} 940 2810 0 0 {name=l212 lab=r18}
N 880 2780 860 2780 {lab=vss}
C {lab_pin.sym} 860 2780 0 0 {name=l213 lab=vss}
N 920 2750 940 2750 {lab=r17}
C {lab_pin.sym} 940 2750 0 0 {name=l214 lab=r17}
N 920 2780 940 2780 {lab=vdd}
C {lab_pin.sym} 940 2780 0 0 {name=l215 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 2940 0 0 {name=kd18 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 2970 940 2970 {lab=r19}
C {lab_pin.sym} 940 2970 0 0 {name=l216 lab=r19}
N 880 2940 860 2940 {lab=vss}
C {lab_pin.sym} 860 2940 0 0 {name=l217 lab=vss}
N 920 2910 940 2910 {lab=r18}
C {lab_pin.sym} 940 2910 0 0 {name=l218 lab=r18}
N 920 2940 940 2940 {lab=vdd}
C {lab_pin.sym} 940 2940 0 0 {name=l219 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 60 0 0 {name=kd19 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 90 1340 90 {lab=r20}
C {lab_pin.sym} 1340 90 0 0 {name=l220 lab=r20}
N 1280 60 1260 60 {lab=vss}
C {lab_pin.sym} 1260 60 0 0 {name=l221 lab=vss}
N 1320 30 1340 30 {lab=r19}
C {lab_pin.sym} 1340 30 0 0 {name=l222 lab=r19}
N 1320 60 1340 60 {lab=vdd}
C {lab_pin.sym} 1340 60 0 0 {name=l223 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 220 0 0 {name=kd20 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 250 1340 250 {lab=r21}
C {lab_pin.sym} 1340 250 0 0 {name=l224 lab=r21}
N 1280 220 1260 220 {lab=vss}
C {lab_pin.sym} 1260 220 0 0 {name=l225 lab=vss}
N 1320 190 1340 190 {lab=r20}
C {lab_pin.sym} 1340 190 0 0 {name=l226 lab=r20}
N 1320 220 1340 220 {lab=vdd}
C {lab_pin.sym} 1340 220 0 0 {name=l227 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 380 0 0 {name=kd21 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 410 1340 410 {lab=r22}
C {lab_pin.sym} 1340 410 0 0 {name=l228 lab=r22}
N 1280 380 1260 380 {lab=vss}
C {lab_pin.sym} 1260 380 0 0 {name=l229 lab=vss}
N 1320 350 1340 350 {lab=r21}
C {lab_pin.sym} 1340 350 0 0 {name=l230 lab=r21}
N 1320 380 1340 380 {lab=vdd}
C {lab_pin.sym} 1340 380 0 0 {name=l231 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 540 0 0 {name=kd22 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 570 1340 570 {lab=r23}
C {lab_pin.sym} 1340 570 0 0 {name=l232 lab=r23}
N 1280 540 1260 540 {lab=vss}
C {lab_pin.sym} 1260 540 0 0 {name=l233 lab=vss}
N 1320 510 1340 510 {lab=r22}
C {lab_pin.sym} 1340 510 0 0 {name=l234 lab=r22}
N 1320 540 1340 540 {lab=vdd}
C {lab_pin.sym} 1340 540 0 0 {name=l235 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 700 0 0 {name=kd23 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 730 1340 730 {lab=kc}
C {lab_pin.sym} 1340 730 0 0 {name=l236 lab=kc}
N 1280 700 1260 700 {lab=vss}
C {lab_pin.sym} 1260 700 0 0 {name=l237 lab=vss}
N 1320 670 1340 670 {lab=r23}
C {lab_pin.sym} 1340 670 0 0 {name=l238 lab=r23}
N 1320 700 1340 700 {lab=vdd}
C {lab_pin.sym} 1340 700 0 0 {name=l239 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1300 860 0 0 {name=mkn L=1 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 1320 830 1340 830 {lab=kc}
C {lab_pin.sym} 1340 830 0 0 {name=l240 lab=kc}
N 1280 860 1260 860 {lab=okc}
C {lab_pin.sym} 1260 860 0 0 {name=l241 lab=okc}
N 1320 890 1340 890 {lab=vss}
C {lab_pin.sym} 1340 890 0 0 {name=l242 lab=vss}
N 1320 860 1340 860 {lab=vss}
C {lab_pin.sym} 1340 860 0 0 {name=l243 lab=vss}
C {capa.sym} 1300 1020 0 0 {name=Ckd value=1e-12 m=1}
N 1300 990 1300 970 {lab=kc}
C {lab_pin.sym} 1300 970 0 0 {name=l244 lab=kc}
N 1300 1050 1300 1070 {lab=vss}
C {lab_pin.sym} 1300 1070 0 0 {name=l245 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 1180 0 0 {name=i3p L=4 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 1210 1340 1210 {lab=kg}
C {lab_pin.sym} 1340 1210 0 0 {name=l246 lab=kg}
N 1280 1180 1260 1180 {lab=kc}
C {lab_pin.sym} 1260 1180 0 0 {name=l247 lab=kc}
N 1320 1150 1340 1150 {lab=vdd}
C {lab_pin.sym} 1340 1150 0 0 {name=l248 lab=vdd}
N 1320 1180 1340 1180 {lab=vdd}
C {lab_pin.sym} 1340 1180 0 0 {name=l249 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1300 1340 0 0 {name=i3n L=4 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 1320 1310 1340 1310 {lab=kg}
C {lab_pin.sym} 1340 1310 0 0 {name=l250 lab=kg}
N 1280 1340 1260 1340 {lab=kc}
C {lab_pin.sym} 1260 1340 0 0 {name=l251 lab=kc}
N 1320 1370 1340 1370 {lab=vss}
C {lab_pin.sym} 1340 1370 0 0 {name=l252 lab=vss}
N 1320 1340 1340 1340 {lab=vss}
C {lab_pin.sym} 1340 1340 0 0 {name=l253 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 1500 0 0 {name=mkw L=1 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 1530 1340 1530 {lab=kq}
C {lab_pin.sym} 1340 1530 0 0 {name=l254 lab=kq}
N 1280 1500 1260 1500 {lab=kg}
C {lab_pin.sym} 1260 1500 0 0 {name=l255 lab=kg}
N 1320 1470 1340 1470 {lab=vdd}
C {lab_pin.sym} 1340 1470 0 0 {name=l256 lab=vdd}
N 1320 1500 1340 1500 {lab=vdd}
C {lab_pin.sym} 1340 1500 0 0 {name=l257 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 1660 0 0 {name=kc0 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 1690 1340 1690 {lab=k1}
C {lab_pin.sym} 1340 1690 0 0 {name=l258 lab=k1}
N 1280 1660 1260 1660 {lab=vss}
C {lab_pin.sym} 1260 1660 0 0 {name=l259 lab=vss}
N 1320 1630 1340 1630 {lab=kq}
C {lab_pin.sym} 1340 1630 0 0 {name=l260 lab=kq}
N 1320 1660 1340 1660 {lab=vdd}
C {lab_pin.sym} 1340 1660 0 0 {name=l261 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 1820 0 0 {name=kc1 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 1850 1340 1850 {lab=k2}
C {lab_pin.sym} 1340 1850 0 0 {name=l262 lab=k2}
N 1280 1820 1260 1820 {lab=vss}
C {lab_pin.sym} 1260 1820 0 0 {name=l263 lab=vss}
N 1320 1790 1340 1790 {lab=k1}
C {lab_pin.sym} 1340 1790 0 0 {name=l264 lab=k1}
N 1320 1820 1340 1820 {lab=vdd}
C {lab_pin.sym} 1340 1820 0 0 {name=l265 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 1980 0 0 {name=kc2 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 2010 1340 2010 {lab=k3}
C {lab_pin.sym} 1340 2010 0 0 {name=l266 lab=k3}
N 1280 1980 1260 1980 {lab=vss}
C {lab_pin.sym} 1260 1980 0 0 {name=l267 lab=vss}
N 1320 1950 1340 1950 {lab=k2}
C {lab_pin.sym} 1340 1950 0 0 {name=l268 lab=k2}
N 1320 1980 1340 1980 {lab=vdd}
C {lab_pin.sym} 1340 1980 0 0 {name=l269 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 2140 0 0 {name=kc3 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 2170 1340 2170 {lab=k4}
C {lab_pin.sym} 1340 2170 0 0 {name=l270 lab=k4}
N 1280 2140 1260 2140 {lab=vss}
C {lab_pin.sym} 1260 2140 0 0 {name=l271 lab=vss}
N 1320 2110 1340 2110 {lab=k3}
C {lab_pin.sym} 1340 2110 0 0 {name=l272 lab=k3}
N 1320 2140 1340 2140 {lab=vdd}
C {lab_pin.sym} 1340 2140 0 0 {name=l273 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 2300 0 0 {name=kc4 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 2330 1340 2330 {lab=k5}
C {lab_pin.sym} 1340 2330 0 0 {name=l274 lab=k5}
N 1280 2300 1260 2300 {lab=vss}
C {lab_pin.sym} 1260 2300 0 0 {name=l275 lab=vss}
N 1320 2270 1340 2270 {lab=k4}
C {lab_pin.sym} 1340 2270 0 0 {name=l276 lab=k4}
N 1320 2300 1340 2300 {lab=vdd}
C {lab_pin.sym} 1340 2300 0 0 {name=l277 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 2460 0 0 {name=kc5 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 2490 1340 2490 {lab=k6}
C {lab_pin.sym} 1340 2490 0 0 {name=l278 lab=k6}
N 1280 2460 1260 2460 {lab=vss}
C {lab_pin.sym} 1260 2460 0 0 {name=l279 lab=vss}
N 1320 2430 1340 2430 {lab=k5}
C {lab_pin.sym} 1340 2430 0 0 {name=l280 lab=k5}
N 1320 2460 1340 2460 {lab=vdd}
C {lab_pin.sym} 1340 2460 0 0 {name=l281 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 2620 0 0 {name=kc6 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 2650 1340 2650 {lab=k7}
C {lab_pin.sym} 1340 2650 0 0 {name=l282 lab=k7}
N 1280 2620 1260 2620 {lab=vss}
C {lab_pin.sym} 1260 2620 0 0 {name=l283 lab=vss}
N 1320 2590 1340 2590 {lab=k6}
C {lab_pin.sym} 1340 2590 0 0 {name=l284 lab=k6}
N 1320 2620 1340 2620 {lab=vdd}
C {lab_pin.sym} 1340 2620 0 0 {name=l285 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 2780 0 0 {name=kc7 L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 2810 1340 2810 {lab=o1}
C {lab_pin.sym} 1340 2810 0 0 {name=l286 lab=o1}
N 1280 2780 1260 2780 {lab=vss}
C {lab_pin.sym} 1260 2780 0 0 {name=l287 lab=vss}
N 1320 2750 1340 2750 {lab=k7}
C {lab_pin.sym} 1340 2750 0 0 {name=l288 lab=k7}
N 1320 2780 1340 2780 {lab=vdd}
C {lab_pin.sym} 1340 2780 0 0 {name=l289 lab=vdd}
C {cells/sky130_fd_sc_hvl__lsbuflv2hv_1.sym} 1300 2940 0 0 {name=Xls_boost}
N 1220 2960 1200 2960 {lab=boost}
C {lab_pin.sym} 1200 2960 0 0 {name=l290 lab=boost}
N 1220 2980 1200 2980 {lab=vdl}
C {lab_pin.sym} 1200 2980 0 0 {name=l291 lab=vdl}
N 1220 3000 1200 3000 {lab=vss}
C {lab_pin.sym} 1200 3000 0 0 {name=l292 lab=vss}
N 1220 3020 1200 3020 {lab=vss}
C {lab_pin.sym} 1200 3020 0 0 {name=l293 lab=vss}
N 1380 2960 1400 2960 {lab=vdd}
C {lab_pin.sym} 1400 2960 0 0 {name=l294 lab=vdd}
N 1380 2980 1400 2980 {lab=vdd}
C {lab_pin.sym} 1400 2980 0 0 {name=l295 lab=vdd}
N 1380 3000 1400 3000 {lab=boost_h}
C {lab_pin.sym} 1400 3000 0 0 {name=l296 lab=boost_h}
C {cells/sky130_fd_sc_hvl__inv_1.sym} 1700 60 0 0 {name=Xiv_boost}
N 1620 80 1600 80 {lab=boost_h}
C {lab_pin.sym} 1600 80 0 0 {name=l297 lab=boost_h}
N 1620 100 1600 100 {lab=vss}
C {lab_pin.sym} 1600 100 0 0 {name=l298 lab=vss}
N 1620 120 1600 120 {lab=vss}
C {lab_pin.sym} 1600 120 0 0 {name=l299 lab=vss}
N 1780 80 1800 80 {lab=vdd}
C {lab_pin.sym} 1800 80 0 0 {name=l300 lab=vdd}
N 1780 100 1800 100 {lab=vdd}
C {lab_pin.sym} 1800 100 0 0 {name=l301 lab=vdd}
N 1780 120 1800 120 {lab=boost_b}
C {lab_pin.sym} 1800 120 0 0 {name=l302 lab=boost_b}
C {cells/sky130_fd_sc_hvl__lsbuflv2hv_1.sym} 1700 240 0 0 {name=Xls_trim0}
N 1620 260 1600 260 {lab=trim0}
C {lab_pin.sym} 1600 260 0 0 {name=l303 lab=trim0}
N 1620 280 1600 280 {lab=vdl}
C {lab_pin.sym} 1600 280 0 0 {name=l304 lab=vdl}
N 1620 300 1600 300 {lab=vss}
C {lab_pin.sym} 1600 300 0 0 {name=l305 lab=vss}
N 1620 320 1600 320 {lab=vss}
C {lab_pin.sym} 1600 320 0 0 {name=l306 lab=vss}
N 1780 260 1800 260 {lab=vdd}
C {lab_pin.sym} 1800 260 0 0 {name=l307 lab=vdd}
N 1780 280 1800 280 {lab=vdd}
C {lab_pin.sym} 1800 280 0 0 {name=l308 lab=vdd}
N 1780 300 1800 300 {lab=trim0_h}
C {lab_pin.sym} 1800 300 0 0 {name=l309 lab=trim0_h}
C {cells/sky130_fd_sc_hvl__inv_1.sym} 1700 440 0 0 {name=Xiv_trim0}
N 1620 460 1600 460 {lab=trim0_h}
C {lab_pin.sym} 1600 460 0 0 {name=l310 lab=trim0_h}
N 1620 480 1600 480 {lab=vss}
C {lab_pin.sym} 1600 480 0 0 {name=l311 lab=vss}
N 1620 500 1600 500 {lab=vss}
C {lab_pin.sym} 1600 500 0 0 {name=l312 lab=vss}
N 1780 460 1800 460 {lab=vdd}
C {lab_pin.sym} 1800 460 0 0 {name=l313 lab=vdd}
N 1780 480 1800 480 {lab=vdd}
C {lab_pin.sym} 1800 480 0 0 {name=l314 lab=vdd}
N 1780 500 1800 500 {lab=trim0_b}
C {lab_pin.sym} 1800 500 0 0 {name=l315 lab=trim0_b}
C {cells/sky130_fd_sc_hvl__lsbuflv2hv_1.sym} 1700 620 0 0 {name=Xls_trim1}
N 1620 640 1600 640 {lab=trim1}
C {lab_pin.sym} 1600 640 0 0 {name=l316 lab=trim1}
N 1620 660 1600 660 {lab=vdl}
C {lab_pin.sym} 1600 660 0 0 {name=l317 lab=vdl}
N 1620 680 1600 680 {lab=vss}
C {lab_pin.sym} 1600 680 0 0 {name=l318 lab=vss}
N 1620 700 1600 700 {lab=vss}
C {lab_pin.sym} 1600 700 0 0 {name=l319 lab=vss}
N 1780 640 1800 640 {lab=vdd}
C {lab_pin.sym} 1800 640 0 0 {name=l320 lab=vdd}
N 1780 660 1800 660 {lab=vdd}
C {lab_pin.sym} 1800 660 0 0 {name=l321 lab=vdd}
N 1780 680 1800 680 {lab=trim1_h}
C {lab_pin.sym} 1800 680 0 0 {name=l322 lab=trim1_h}
C {cells/sky130_fd_sc_hvl__inv_1.sym} 1700 820 0 0 {name=Xiv_trim1}
N 1620 840 1600 840 {lab=trim1_h}
C {lab_pin.sym} 1600 840 0 0 {name=l323 lab=trim1_h}
N 1620 860 1600 860 {lab=vss}
C {lab_pin.sym} 1600 860 0 0 {name=l324 lab=vss}
N 1620 880 1600 880 {lab=vss}
C {lab_pin.sym} 1600 880 0 0 {name=l325 lab=vss}
N 1780 840 1800 840 {lab=vdd}
C {lab_pin.sym} 1800 840 0 0 {name=l326 lab=vdd}
N 1780 860 1800 860 {lab=vdd}
C {lab_pin.sym} 1800 860 0 0 {name=l327 lab=vdd}
N 1780 880 1800 880 {lab=trim1_b}
C {lab_pin.sym} 1800 880 0 0 {name=l328 lab=trim1_b}
C {cells/sky130_fd_sc_hvl__lsbuflv2hv_1.sym} 1700 1000 0 0 {name=Xls_trim2}
N 1620 1020 1600 1020 {lab=trim2}
C {lab_pin.sym} 1600 1020 0 0 {name=l329 lab=trim2}
N 1620 1040 1600 1040 {lab=vdl}
C {lab_pin.sym} 1600 1040 0 0 {name=l330 lab=vdl}
N 1620 1060 1600 1060 {lab=vss}
C {lab_pin.sym} 1600 1060 0 0 {name=l331 lab=vss}
N 1620 1080 1600 1080 {lab=vss}
C {lab_pin.sym} 1600 1080 0 0 {name=l332 lab=vss}
N 1780 1020 1800 1020 {lab=vdd}
C {lab_pin.sym} 1800 1020 0 0 {name=l333 lab=vdd}
N 1780 1040 1800 1040 {lab=vdd}
C {lab_pin.sym} 1800 1040 0 0 {name=l334 lab=vdd}
N 1780 1060 1800 1060 {lab=trim2_h}
C {lab_pin.sym} 1800 1060 0 0 {name=l335 lab=trim2_h}
C {cells/sky130_fd_sc_hvl__inv_1.sym} 1700 1200 0 0 {name=Xiv_trim2}
N 1620 1220 1600 1220 {lab=trim2_h}
C {lab_pin.sym} 1600 1220 0 0 {name=l336 lab=trim2_h}
N 1620 1240 1600 1240 {lab=vss}
C {lab_pin.sym} 1600 1240 0 0 {name=l337 lab=vss}
N 1620 1260 1600 1260 {lab=vss}
C {lab_pin.sym} 1600 1260 0 0 {name=l338 lab=vss}
N 1780 1220 1800 1220 {lab=vdd}
C {lab_pin.sym} 1800 1220 0 0 {name=l339 lab=vdd}
N 1780 1240 1800 1240 {lab=vdd}
C {lab_pin.sym} 1800 1240 0 0 {name=l340 lab=vdd}
N 1780 1260 1800 1260 {lab=trim2_b}
C {lab_pin.sym} 1800 1260 0 0 {name=l341 lab=trim2_b}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1700 1380 0 0 {name=mm L=20 W=0.42 nf=1 mult=17 model=pfet_g5v0d10v5 spiceprefix=X}
N 1720 1410 1740 1410 {lab=vnc}
C {lab_pin.sym} 1740 1410 0 0 {name=l342 lab=vnc}
N 1680 1380 1660 1380 {lab=vg}
C {lab_pin.sym} 1660 1380 0 0 {name=l343 lab=vg}
N 1720 1350 1740 1350 {lab=vdd}
C {lab_pin.sym} 1740 1350 0 0 {name=l344 lab=vdd}
N 1720 1380 1740 1380 {lab=vdd}
C {lab_pin.sym} 1740 1380 0 0 {name=l345 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1700 1540 0 0 {name=mt0 L=22.5 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1720 1570 1740 1570 {lab=ts0}
C {lab_pin.sym} 1740 1570 0 0 {name=l346 lab=ts0}
N 1680 1540 1660 1540 {lab=vg}
C {lab_pin.sym} 1660 1540 0 0 {name=l347 lab=vg}
N 1720 1510 1740 1510 {lab=vdd}
C {lab_pin.sym} 1740 1510 0 0 {name=l348 lab=vdd}
N 1720 1540 1740 1540 {lab=vdd}
C {lab_pin.sym} 1740 1540 0 0 {name=l349 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1700 1700 0 0 {name=mw0 L=0.5 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1720 1730 1740 1730 {lab=vnc}
C {lab_pin.sym} 1740 1730 0 0 {name=l350 lab=vnc}
N 1680 1700 1660 1700 {lab=trim0_b}
C {lab_pin.sym} 1660 1700 0 0 {name=l351 lab=trim0_b}
N 1720 1670 1740 1670 {lab=ts0}
C {lab_pin.sym} 1740 1670 0 0 {name=l352 lab=ts0}
N 1720 1700 1740 1700 {lab=vdd}
C {lab_pin.sym} 1740 1700 0 0 {name=l353 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1700 1860 0 0 {name=mt1 L=20.7 W=0.42 nf=1 mult=2 model=pfet_g5v0d10v5 spiceprefix=X}
N 1720 1890 1740 1890 {lab=ts1}
C {lab_pin.sym} 1740 1890 0 0 {name=l354 lab=ts1}
N 1680 1860 1660 1860 {lab=vg}
C {lab_pin.sym} 1660 1860 0 0 {name=l355 lab=vg}
N 1720 1830 1740 1830 {lab=vdd}
C {lab_pin.sym} 1740 1830 0 0 {name=l356 lab=vdd}
N 1720 1860 1740 1860 {lab=vdd}
C {lab_pin.sym} 1740 1860 0 0 {name=l357 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1700 2020 0 0 {name=mw1 L=0.5 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1720 2050 1740 2050 {lab=vnc}
C {lab_pin.sym} 1740 2050 0 0 {name=l358 lab=vnc}
N 1680 2020 1660 2020 {lab=trim1_b}
C {lab_pin.sym} 1660 2020 0 0 {name=l359 lab=trim1_b}
N 1720 1990 1740 1990 {lab=ts1}
C {lab_pin.sym} 1740 1990 0 0 {name=l360 lab=ts1}
N 1720 2020 1740 2020 {lab=vdd}
C {lab_pin.sym} 1740 2020 0 0 {name=l361 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1700 2180 0 0 {name=mt2 L=20 W=0.42 nf=1 mult=4 model=pfet_g5v0d10v5 spiceprefix=X}
N 1720 2210 1740 2210 {lab=ts2}
C {lab_pin.sym} 1740 2210 0 0 {name=l362 lab=ts2}
N 1680 2180 1660 2180 {lab=vg}
C {lab_pin.sym} 1660 2180 0 0 {name=l363 lab=vg}
N 1720 2150 1740 2150 {lab=vdd}
C {lab_pin.sym} 1740 2150 0 0 {name=l364 lab=vdd}
N 1720 2180 1740 2180 {lab=vdd}
C {lab_pin.sym} 1740 2180 0 0 {name=l365 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1700 2340 0 0 {name=mw2 L=0.5 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1720 2370 1740 2370 {lab=vnc}
C {lab_pin.sym} 1740 2370 0 0 {name=l366 lab=vnc}
N 1680 2340 1660 2340 {lab=trim2_b}
C {lab_pin.sym} 1660 2340 0 0 {name=l367 lab=trim2_b}
N 1720 2310 1740 2310 {lab=ts2}
C {lab_pin.sym} 1740 2310 0 0 {name=l368 lab=ts2}
N 1720 2340 1740 2340 {lab=vdd}
C {lab_pin.sym} 1740 2340 0 0 {name=l369 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1700 2500 0 0 {name=mdc1 L=1 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 1720 2470 1740 2470 {lab=vnc}
C {lab_pin.sym} 1740 2470 0 0 {name=l370 lab=vnc}
N 1680 2500 1660 2500 {lab=vnc}
C {lab_pin.sym} 1660 2500 0 0 {name=l371 lab=vnc}
N 1720 2530 1740 2530 {lab=vn}
C {lab_pin.sym} 1740 2530 0 0 {name=l372 lab=vn}
N 1720 2500 1740 2500 {lab=vss}
C {lab_pin.sym} 1740 2500 0 0 {name=l373 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1700 2660 0 0 {name=mdm1 L=4 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 1720 2630 1740 2630 {lab=vn}
C {lab_pin.sym} 1740 2630 0 0 {name=l374 lab=vn}
N 1680 2660 1660 2660 {lab=vn}
C {lab_pin.sym} 1660 2660 0 0 {name=l375 lab=vn}
N 1720 2690 1740 2690 {lab=vss}
C {lab_pin.sym} 1740 2690 0 0 {name=l376 lab=vss}
N 1720 2660 1740 2660 {lab=vss}
C {lab_pin.sym} 1740 2660 0 0 {name=l377 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1700 2820 0 0 {name=msb L=0.5 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 1720 2790 1740 2790 {lab=vnc}
C {lab_pin.sym} 1740 2790 0 0 {name=l378 lab=vnc}
N 1680 2820 1660 2820 {lab=boost_b}
C {lab_pin.sym} 1660 2820 0 0 {name=l379 lab=boost_b}
N 1720 2850 1740 2850 {lab=vns}
C {lab_pin.sym} 1740 2850 0 0 {name=l380 lab=vns}
N 1720 2820 1740 2820 {lab=vss}
C {lab_pin.sym} 1740 2820 0 0 {name=l381 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1700 2980 0 0 {name=mdc2 L=1 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 1720 2950 1740 2950 {lab=vns}
C {lab_pin.sym} 1740 2950 0 0 {name=l382 lab=vns}
N 1680 2980 1660 2980 {lab=vnc}
C {lab_pin.sym} 1660 2980 0 0 {name=l383 lab=vnc}
N 1720 3010 1740 3010 {lab=vn2}
C {lab_pin.sym} 1740 3010 0 0 {name=l384 lab=vn2}
N 1720 2980 1740 2980 {lab=vss}
C {lab_pin.sym} 1740 2980 0 0 {name=l385 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 60 0 0 {name=mdm2 L=4 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 30 2140 30 {lab=vn2}
C {lab_pin.sym} 2140 30 0 0 {name=l386 lab=vn2}
N 2080 60 2060 60 {lab=vn}
C {lab_pin.sym} 2060 60 0 0 {name=l387 lab=vn}
N 2120 90 2140 90 {lab=vss}
C {lab_pin.sym} 2140 90 0 0 {name=l388 lab=vss}
N 2120 60 2140 60 {lab=vss}
C {lab_pin.sym} 2140 60 0 0 {name=l389 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 220 0 0 {name=mibtp0 L=4 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 190 2140 190 {lab=ibtpm}
C {lab_pin.sym} 2140 190 0 0 {name=l390 lab=ibtpm}
N 2080 220 2060 220 {lab=vn}
C {lab_pin.sym} 2060 220 0 0 {name=l391 lab=vn}
N 2120 250 2140 250 {lab=vss}
C {lab_pin.sym} 2140 250 0 0 {name=l392 lab=vss}
N 2120 220 2140 220 {lab=vss}
C {lab_pin.sym} 2140 220 0 0 {name=l393 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 380 0 0 {name=cibtp0 L=1 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 350 2140 350 {lab=ibtp}
C {lab_pin.sym} 2140 350 0 0 {name=l394 lab=ibtp}
N 2080 380 2060 380 {lab=vnc}
C {lab_pin.sym} 2060 380 0 0 {name=l395 lab=vnc}
N 2120 410 2140 410 {lab=ibtpm}
C {lab_pin.sym} 2140 410 0 0 {name=l396 lab=ibtpm}
N 2120 380 2140 380 {lab=vss}
C {lab_pin.sym} 2140 380 0 0 {name=l397 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 540 0 0 {name=mibtp1 L=4 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 510 2140 510 {lab=ibtpm}
C {lab_pin.sym} 2140 510 0 0 {name=l398 lab=ibtpm}
N 2080 540 2060 540 {lab=vn}
C {lab_pin.sym} 2060 540 0 0 {name=l399 lab=vn}
N 2120 570 2140 570 {lab=vss}
C {lab_pin.sym} 2140 570 0 0 {name=l400 lab=vss}
N 2120 540 2140 540 {lab=vss}
C {lab_pin.sym} 2140 540 0 0 {name=l401 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 700 0 0 {name=cibtp1 L=1 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 670 2140 670 {lab=ibtp}
C {lab_pin.sym} 2140 670 0 0 {name=l402 lab=ibtp}
N 2080 700 2060 700 {lab=vnc}
C {lab_pin.sym} 2060 700 0 0 {name=l403 lab=vnc}
N 2120 730 2140 730 {lab=ibtpm}
C {lab_pin.sym} 2140 730 0 0 {name=l404 lab=ibtpm}
N 2120 700 2140 700 {lab=vss}
C {lab_pin.sym} 2140 700 0 0 {name=l405 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 860 0 0 {name=mibtp2 L=4 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 830 2140 830 {lab=ibtpm}
C {lab_pin.sym} 2140 830 0 0 {name=l406 lab=ibtpm}
N 2080 860 2060 860 {lab=vn}
C {lab_pin.sym} 2060 860 0 0 {name=l407 lab=vn}
N 2120 890 2140 890 {lab=vss}
C {lab_pin.sym} 2140 890 0 0 {name=l408 lab=vss}
N 2120 860 2140 860 {lab=vss}
C {lab_pin.sym} 2140 860 0 0 {name=l409 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 1020 0 0 {name=cibtp2 L=1 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 990 2140 990 {lab=ibtp}
C {lab_pin.sym} 2140 990 0 0 {name=l410 lab=ibtp}
N 2080 1020 2060 1020 {lab=vnc}
C {lab_pin.sym} 2060 1020 0 0 {name=l411 lab=vnc}
N 2120 1050 2140 1050 {lab=ibtpm}
C {lab_pin.sym} 2140 1050 0 0 {name=l412 lab=ibtpm}
N 2120 1020 2140 1020 {lab=vss}
C {lab_pin.sym} 2140 1020 0 0 {name=l413 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 1180 0 0 {name=mibtp3 L=4 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 1150 2140 1150 {lab=ibtpm}
C {lab_pin.sym} 2140 1150 0 0 {name=l414 lab=ibtpm}
N 2080 1180 2060 1180 {lab=vn}
C {lab_pin.sym} 2060 1180 0 0 {name=l415 lab=vn}
N 2120 1210 2140 1210 {lab=vss}
C {lab_pin.sym} 2140 1210 0 0 {name=l416 lab=vss}
N 2120 1180 2140 1180 {lab=vss}
C {lab_pin.sym} 2140 1180 0 0 {name=l417 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 1340 0 0 {name=cibtp3 L=1 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 1310 2140 1310 {lab=ibtp}
C {lab_pin.sym} 2140 1310 0 0 {name=l418 lab=ibtp}
N 2080 1340 2060 1340 {lab=vnc}
C {lab_pin.sym} 2060 1340 0 0 {name=l419 lab=vnc}
N 2120 1370 2140 1370 {lab=ibtpm}
C {lab_pin.sym} 2140 1370 0 0 {name=l420 lab=ibtpm}
N 2120 1340 2140 1340 {lab=vss}
C {lab_pin.sym} 2140 1340 0 0 {name=l421 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 1500 0 0 {name=mibtp4 L=4 W=0.809 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 1470 2140 1470 {lab=ibtpm}
C {lab_pin.sym} 2140 1470 0 0 {name=l422 lab=ibtpm}
N 2080 1500 2060 1500 {lab=vn}
C {lab_pin.sym} 2060 1500 0 0 {name=l423 lab=vn}
N 2120 1530 2140 1530 {lab=vss}
C {lab_pin.sym} 2140 1530 0 0 {name=l424 lab=vss}
N 2120 1500 2140 1500 {lab=vss}
C {lab_pin.sym} 2140 1500 0 0 {name=l425 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 1660 0 0 {name=cibtp4 L=1 W=0.809 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 1630 2140 1630 {lab=ibtp}
C {lab_pin.sym} 2140 1630 0 0 {name=l426 lab=ibtp}
N 2080 1660 2060 1660 {lab=vnc}
C {lab_pin.sym} 2060 1660 0 0 {name=l427 lab=vnc}
N 2120 1690 2140 1690 {lab=ibtpm}
C {lab_pin.sym} 2140 1690 0 0 {name=l428 lab=ibtpm}
N 2120 1660 2140 1660 {lab=vss}
C {lab_pin.sym} 2140 1660 0 0 {name=l429 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 1820 0 0 {name=mibp0 L=4 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 1790 2140 1790 {lab=ibpm}
C {lab_pin.sym} 2140 1790 0 0 {name=l430 lab=ibpm}
N 2080 1820 2060 1820 {lab=vn}
C {lab_pin.sym} 2060 1820 0 0 {name=l431 lab=vn}
N 2120 1850 2140 1850 {lab=vss}
C {lab_pin.sym} 2140 1850 0 0 {name=l432 lab=vss}
N 2120 1820 2140 1820 {lab=vss}
C {lab_pin.sym} 2140 1820 0 0 {name=l433 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 1980 0 0 {name=cibp0 L=1 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 1950 2140 1950 {lab=ibp}
C {lab_pin.sym} 2140 1950 0 0 {name=l434 lab=ibp}
N 2080 1980 2060 1980 {lab=vnc}
C {lab_pin.sym} 2060 1980 0 0 {name=l435 lab=vnc}
N 2120 2010 2140 2010 {lab=ibpm}
C {lab_pin.sym} 2140 2010 0 0 {name=l436 lab=ibpm}
N 2120 1980 2140 1980 {lab=vss}
C {lab_pin.sym} 2140 1980 0 0 {name=l437 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 2140 0 0 {name=mibp1 L=4 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 2110 2140 2110 {lab=ibpm}
C {lab_pin.sym} 2140 2110 0 0 {name=l438 lab=ibpm}
N 2080 2140 2060 2140 {lab=vn}
C {lab_pin.sym} 2060 2140 0 0 {name=l439 lab=vn}
N 2120 2170 2140 2170 {lab=vss}
C {lab_pin.sym} 2140 2170 0 0 {name=l440 lab=vss}
N 2120 2140 2140 2140 {lab=vss}
C {lab_pin.sym} 2140 2140 0 0 {name=l441 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 2300 0 0 {name=cibp1 L=1 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 2270 2140 2270 {lab=ibp}
C {lab_pin.sym} 2140 2270 0 0 {name=l442 lab=ibp}
N 2080 2300 2060 2300 {lab=vnc}
C {lab_pin.sym} 2060 2300 0 0 {name=l443 lab=vnc}
N 2120 2330 2140 2330 {lab=ibpm}
C {lab_pin.sym} 2140 2330 0 0 {name=l444 lab=ibpm}
N 2120 2300 2140 2300 {lab=vss}
C {lab_pin.sym} 2140 2300 0 0 {name=l445 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 2460 0 0 {name=mibp2 L=4 W=1.511 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 2430 2140 2430 {lab=ibpm}
C {lab_pin.sym} 2140 2430 0 0 {name=l446 lab=ibpm}
N 2080 2460 2060 2460 {lab=vn}
C {lab_pin.sym} 2060 2460 0 0 {name=l447 lab=vn}
N 2120 2490 2140 2490 {lab=vss}
C {lab_pin.sym} 2140 2490 0 0 {name=l448 lab=vss}
N 2120 2460 2140 2460 {lab=vss}
C {lab_pin.sym} 2140 2460 0 0 {name=l449 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 2620 0 0 {name=cibp2 L=1 W=1.511 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 2590 2140 2590 {lab=ibp}
C {lab_pin.sym} 2140 2590 0 0 {name=l450 lab=ibp}
N 2080 2620 2060 2620 {lab=vnc}
C {lab_pin.sym} 2060 2620 0 0 {name=l451 lab=vnc}
N 2120 2650 2140 2650 {lab=ibpm}
C {lab_pin.sym} 2140 2650 0 0 {name=l452 lab=ibpm}
N 2120 2620 2140 2620 {lab=vss}
C {lab_pin.sym} 2140 2620 0 0 {name=l453 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 2780 0 0 {name=mivbl00 L=4 W=1.837 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 2750 2140 2750 {lab=ivbl0m}
C {lab_pin.sym} 2140 2750 0 0 {name=l454 lab=ivbl0m}
N 2080 2780 2060 2780 {lab=vn}
C {lab_pin.sym} 2060 2780 0 0 {name=l455 lab=vn}
N 2120 2810 2140 2810 {lab=vss}
C {lab_pin.sym} 2140 2810 0 0 {name=l456 lab=vss}
N 2120 2780 2140 2780 {lab=vss}
C {lab_pin.sym} 2140 2780 0 0 {name=l457 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 2940 0 0 {name=civbl00 L=1 W=1.837 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 2910 2140 2910 {lab=ivbl0}
C {lab_pin.sym} 2140 2910 0 0 {name=l458 lab=ivbl0}
N 2080 2940 2060 2940 {lab=vnc}
C {lab_pin.sym} 2060 2940 0 0 {name=l459 lab=vnc}
N 2120 2970 2140 2970 {lab=ivbl0m}
C {lab_pin.sym} 2140 2970 0 0 {name=l460 lab=ivbl0m}
N 2120 2940 2140 2940 {lab=vss}
C {lab_pin.sym} 2140 2940 0 0 {name=l461 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2500 60 0 0 {name=mfm L=4 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2520 30 2540 30 {lab=vfm}
C {lab_pin.sym} 2540 30 0 0 {name=l462 lab=vfm}
N 2480 60 2460 60 {lab=vn}
C {lab_pin.sym} 2460 60 0 0 {name=l463 lab=vn}
N 2520 90 2540 90 {lab=vss}
C {lab_pin.sym} 2540 90 0 0 {name=l464 lab=vss}
N 2520 60 2540 60 {lab=vss}
C {lab_pin.sym} 2540 60 0 0 {name=l465 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2500 220 0 0 {name=mfc L=1 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2520 190 2540 190 {lab=vp}
C {lab_pin.sym} 2540 190 0 0 {name=l466 lab=vp}
N 2480 220 2460 220 {lab=vnc}
C {lab_pin.sym} 2460 220 0 0 {name=l467 lab=vnc}
N 2520 250 2540 250 {lab=vfm}
C {lab_pin.sym} 2540 250 0 0 {name=l468 lab=vfm}
N 2520 220 2540 220 {lab=vss}
C {lab_pin.sym} 2540 220 0 0 {name=l469 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 380 0 0 {name=mvp L=15 W=2 nf=1 mult=2 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 410 2540 410 {lab=vp}
C {lab_pin.sym} 2540 410 0 0 {name=l470 lab=vp}
N 2480 380 2460 380 {lab=vp}
C {lab_pin.sym} 2460 380 0 0 {name=l471 lab=vp}
N 2520 350 2540 350 {lab=vdd}
C {lab_pin.sym} 2540 350 0 0 {name=l472 lab=vdd}
N 2520 380 2540 380 {lab=vdd}
C {lab_pin.sym} 2540 380 0 0 {name=l473 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 540 0 0 {name=mbd L=60 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 570 2540 570 {lab=vcb}
C {lab_pin.sym} 2540 570 0 0 {name=l474 lab=vcb}
N 2480 540 2460 540 {lab=vcb}
C {lab_pin.sym} 2460 540 0 0 {name=l475 lab=vcb}
N 2520 510 2540 510 {lab=vdd}
C {lab_pin.sym} 2540 510 0 0 {name=l476 lab=vdd}
N 2520 540 2540 540 {lab=vdd}
C {lab_pin.sym} 2540 540 0 0 {name=l477 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2500 700 0 0 {name=mbm L=4 W=0.8 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2520 670 2540 670 {lab=vbm}
C {lab_pin.sym} 2540 670 0 0 {name=l478 lab=vbm}
N 2480 700 2460 700 {lab=vn}
C {lab_pin.sym} 2460 700 0 0 {name=l479 lab=vn}
N 2520 730 2540 730 {lab=vss}
C {lab_pin.sym} 2540 730 0 0 {name=l480 lab=vss}
N 2520 700 2540 700 {lab=vss}
C {lab_pin.sym} 2540 700 0 0 {name=l481 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2500 860 0 0 {name=mbc L=1 W=0.8 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2520 830 2540 830 {lab=vcb}
C {lab_pin.sym} 2540 830 0 0 {name=l482 lab=vcb}
N 2480 860 2460 860 {lab=vnc}
C {lab_pin.sym} 2460 860 0 0 {name=l483 lab=vnc}
N 2520 890 2540 890 {lab=vbm}
C {lab_pin.sym} 2540 890 0 0 {name=l484 lab=vbm}
N 2520 860 2540 860 {lab=vss}
C {lab_pin.sym} 2540 860 0 0 {name=l485 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 1020 0 0 {name=mibn0 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 1050 2540 1050 {lab=ibnm}
C {lab_pin.sym} 2540 1050 0 0 {name=l486 lab=ibnm}
N 2480 1020 2460 1020 {lab=vp}
C {lab_pin.sym} 2460 1020 0 0 {name=l487 lab=vp}
N 2520 990 2540 990 {lab=vdd}
C {lab_pin.sym} 2540 990 0 0 {name=l488 lab=vdd}
N 2520 1020 2540 1020 {lab=vdd}
C {lab_pin.sym} 2540 1020 0 0 {name=l489 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 1180 0 0 {name=mibn1 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 1210 2540 1210 {lab=ibnm}
C {lab_pin.sym} 2540 1210 0 0 {name=l490 lab=ibnm}
N 2480 1180 2460 1180 {lab=vp}
C {lab_pin.sym} 2460 1180 0 0 {name=l491 lab=vp}
N 2520 1150 2540 1150 {lab=vdd}
C {lab_pin.sym} 2540 1150 0 0 {name=l492 lab=vdd}
N 2520 1180 2540 1180 {lab=vdd}
C {lab_pin.sym} 2540 1180 0 0 {name=l493 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 1340 0 0 {name=mibn2 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 1370 2540 1370 {lab=ibnm}
C {lab_pin.sym} 2540 1370 0 0 {name=l494 lab=ibnm}
N 2480 1340 2460 1340 {lab=vp}
C {lab_pin.sym} 2460 1340 0 0 {name=l495 lab=vp}
N 2520 1310 2540 1310 {lab=vdd}
C {lab_pin.sym} 2540 1310 0 0 {name=l496 lab=vdd}
N 2520 1340 2540 1340 {lab=vdd}
C {lab_pin.sym} 2540 1340 0 0 {name=l497 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 1500 0 0 {name=mibn3 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 1530 2540 1530 {lab=ibnm}
C {lab_pin.sym} 2540 1530 0 0 {name=l498 lab=ibnm}
N 2480 1500 2460 1500 {lab=vp}
C {lab_pin.sym} 2460 1500 0 0 {name=l499 lab=vp}
N 2520 1470 2540 1470 {lab=vdd}
C {lab_pin.sym} 2540 1470 0 0 {name=l500 lab=vdd}
N 2520 1500 2540 1500 {lab=vdd}
C {lab_pin.sym} 2540 1500 0 0 {name=l501 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 1660 0 0 {name=mibn4 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 1690 2540 1690 {lab=ibnm}
C {lab_pin.sym} 2540 1690 0 0 {name=l502 lab=ibnm}
N 2480 1660 2460 1660 {lab=vp}
C {lab_pin.sym} 2460 1660 0 0 {name=l503 lab=vp}
N 2520 1630 2540 1630 {lab=vdd}
C {lab_pin.sym} 2540 1630 0 0 {name=l504 lab=vdd}
N 2520 1660 2540 1660 {lab=vdd}
C {lab_pin.sym} 2540 1660 0 0 {name=l505 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 1820 0 0 {name=mibn5 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 1850 2540 1850 {lab=ibnm}
C {lab_pin.sym} 2540 1850 0 0 {name=l506 lab=ibnm}
N 2480 1820 2460 1820 {lab=vp}
C {lab_pin.sym} 2460 1820 0 0 {name=l507 lab=vp}
N 2520 1790 2540 1790 {lab=vdd}
C {lab_pin.sym} 2540 1790 0 0 {name=l508 lab=vdd}
N 2520 1820 2540 1820 {lab=vdd}
C {lab_pin.sym} 2540 1820 0 0 {name=l509 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 1980 0 0 {name=mibn6 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 2010 2540 2010 {lab=ibnm}
C {lab_pin.sym} 2540 2010 0 0 {name=l510 lab=ibnm}
N 2480 1980 2460 1980 {lab=vp}
C {lab_pin.sym} 2460 1980 0 0 {name=l511 lab=vp}
N 2520 1950 2540 1950 {lab=vdd}
C {lab_pin.sym} 2540 1950 0 0 {name=l512 lab=vdd}
N 2520 1980 2540 1980 {lab=vdd}
C {lab_pin.sym} 2540 1980 0 0 {name=l513 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 2140 0 0 {name=mibn7 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 2170 2540 2170 {lab=ibnm}
C {lab_pin.sym} 2540 2170 0 0 {name=l514 lab=ibnm}
N 2480 2140 2460 2140 {lab=vp}
C {lab_pin.sym} 2460 2140 0 0 {name=l515 lab=vp}
N 2520 2110 2540 2110 {lab=vdd}
C {lab_pin.sym} 2540 2110 0 0 {name=l516 lab=vdd}
N 2520 2140 2540 2140 {lab=vdd}
C {lab_pin.sym} 2540 2140 0 0 {name=l517 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 2300 0 0 {name=mibn8 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 2330 2540 2330 {lab=ibnm}
C {lab_pin.sym} 2540 2330 0 0 {name=l518 lab=ibnm}
N 2480 2300 2460 2300 {lab=vp}
C {lab_pin.sym} 2460 2300 0 0 {name=l519 lab=vp}
N 2520 2270 2540 2270 {lab=vdd}
C {lab_pin.sym} 2540 2270 0 0 {name=l520 lab=vdd}
N 2520 2300 2540 2300 {lab=vdd}
C {lab_pin.sym} 2540 2300 0 0 {name=l521 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 2460 0 0 {name=mibn9 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 2490 2540 2490 {lab=ibnm}
C {lab_pin.sym} 2540 2490 0 0 {name=l522 lab=ibnm}
N 2480 2460 2460 2460 {lab=vp}
C {lab_pin.sym} 2460 2460 0 0 {name=l523 lab=vp}
N 2520 2430 2540 2430 {lab=vdd}
C {lab_pin.sym} 2540 2430 0 0 {name=l524 lab=vdd}
N 2520 2460 2540 2460 {lab=vdd}
C {lab_pin.sym} 2540 2460 0 0 {name=l525 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 2620 0 0 {name=mibn10 L=15 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 2650 2540 2650 {lab=ibnm}
C {lab_pin.sym} 2540 2650 0 0 {name=l526 lab=ibnm}
N 2480 2620 2460 2620 {lab=vp}
C {lab_pin.sym} 2460 2620 0 0 {name=l527 lab=vp}
N 2520 2590 2540 2590 {lab=vdd}
C {lab_pin.sym} 2540 2590 0 0 {name=l528 lab=vdd}
N 2520 2620 2540 2620 {lab=vdd}
C {lab_pin.sym} 2540 2620 0 0 {name=l529 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 2780 0 0 {name=mibn11 L=15 W=1.411 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 2810 2540 2810 {lab=ibnm}
C {lab_pin.sym} 2540 2810 0 0 {name=l530 lab=ibnm}
N 2480 2780 2460 2780 {lab=vp}
C {lab_pin.sym} 2460 2780 0 0 {name=l531 lab=vp}
N 2520 2750 2540 2750 {lab=vdd}
C {lab_pin.sym} 2540 2750 0 0 {name=l532 lab=vdd}
N 2520 2780 2540 2780 {lab=vdd}
C {lab_pin.sym} 2540 2780 0 0 {name=l533 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2500 2940 0 0 {name=cibn L=1 W=40 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2520 2970 2540 2970 {lab=ibn}
C {lab_pin.sym} 2540 2970 0 0 {name=l534 lab=ibn}
N 2480 2940 2460 2940 {lab=vcb}
C {lab_pin.sym} 2460 2940 0 0 {name=l535 lab=vcb}
N 2520 2910 2540 2910 {lab=ibnm}
C {lab_pin.sym} 2540 2910 0 0 {name=l536 lab=ibnm}
N 2520 2940 2540 2940 {lab=vdd}
C {lab_pin.sym} 2540 2940 0 0 {name=l537 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2900 60 0 0 {name=dtp L=15 W=2 nf=1 mult=2 model=pfet_g5v0d10v5 spiceprefix=X}
N 2920 90 2940 90 {lab=dv}
C {lab_pin.sym} 2940 90 0 0 {name=l538 lab=dv}
N 2880 60 2860 60 {lab=vp}
C {lab_pin.sym} 2860 60 0 0 {name=l539 lab=vp}
N 2920 30 2940 30 {lab=dvs}
C {lab_pin.sym} 2940 30 0 0 {name=l540 lab=dvs}
N 2920 60 2940 60 {lab=vdd}
C {lab_pin.sym} 2940 60 0 0 {name=l541 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2900 220 0 0 {name=dtu L=20 W=0.42 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2920 250 2940 250 {lab=dv}
C {lab_pin.sym} 2940 250 0 0 {name=l542 lab=dv}
N 2880 220 2860 220 {lab=vg}
C {lab_pin.sym} 2860 220 0 0 {name=l543 lab=vg}
N 2920 190 2940 190 {lab=dvs}
C {lab_pin.sym} 2940 190 0 0 {name=l544 lab=dvs}
N 2920 220 2940 220 {lab=vdd}
C {lab_pin.sym} 2940 220 0 0 {name=l545 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2900 380 0 0 {name=dtn L=8 W=2.25 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2920 350 2940 350 {lab=dv}
C {lab_pin.sym} 2940 350 0 0 {name=l546 lab=dv}
N 2880 380 2860 380 {lab=ibn}
C {lab_pin.sym} 2860 380 0 0 {name=l547 lab=ibn}
N 2920 410 2940 410 {lab=vss}
C {lab_pin.sym} 2940 410 0 0 {name=l548 lab=vss}
N 2920 380 2940 380 {lab=vss}
C {lab_pin.sym} 2940 380 0 0 {name=l549 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2900 540 0 0 {name=dvp L=1 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2920 570 2940 570 {lab=env}
C {lab_pin.sym} 2940 570 0 0 {name=l550 lab=env}
N 2880 540 2860 540 {lab=dv}
C {lab_pin.sym} 2860 540 0 0 {name=l551 lab=dv}
N 2920 510 2940 510 {lab=vdd}
C {lab_pin.sym} 2940 510 0 0 {name=l552 lab=vdd}
N 2920 540 2940 540 {lab=vdd}
C {lab_pin.sym} 2940 540 0 0 {name=l553 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2900 700 0 0 {name=dvn L=1 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2920 670 2940 670 {lab=env}
C {lab_pin.sym} 2940 670 0 0 {name=l554 lab=env}
N 2880 700 2860 700 {lab=dv}
C {lab_pin.sym} 2860 700 0 0 {name=l555 lab=dv}
N 2920 730 2940 730 {lab=vss}
C {lab_pin.sym} 2940 730 0 0 {name=l556 lab=vss}
N 2920 700 2940 700 {lab=vss}
C {lab_pin.sym} 2940 700 0 0 {name=l557 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2900 860 0 0 {name=hold L=0.5 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2920 890 2940 890 {lab=ibtp}
C {lab_pin.sym} 2940 890 0 0 {name=l558 lab=ibtp}
N 2880 860 2860 860 {lab=env}
C {lab_pin.sym} 2860 860 0 0 {name=l559 lab=env}
N 2920 830 2940 830 {lab=vdd}
C {lab_pin.sym} 2940 830 0 0 {name=l560 lab=vdd}
N 2920 860 2940 860 {lab=vdd}
C {lab_pin.sym} 2940 860 0 0 {name=l561 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2900 1020 0 0 {name=g1p L=1 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2920 1050 2940 1050 {lab=okq}
C {lab_pin.sym} 2940 1050 0 0 {name=l562 lab=okq}
N 2880 1020 2860 1020 {lab=sua}
C {lab_pin.sym} 2860 1020 0 0 {name=l563 lab=sua}
N 2920 990 2940 990 {lab=vdd}
C {lab_pin.sym} 2940 990 0 0 {name=l564 lab=vdd}
N 2920 1020 2940 1020 {lab=vdd}
C {lab_pin.sym} 2940 1020 0 0 {name=l565 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2900 1180 0 0 {name=g2p L=1 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2920 1210 2940 1210 {lab=ok}
C {lab_pin.sym} 2940 1210 0 0 {name=l566 lab=ok}
N 2880 1180 2860 1180 {lab=dv}
C {lab_pin.sym} 2860 1180 0 0 {name=l567 lab=dv}
N 2920 1150 2940 1150 {lab=okq}
C {lab_pin.sym} 2940 1150 0 0 {name=l568 lab=okq}
N 2920 1180 2940 1180 {lab=vdd}
C {lab_pin.sym} 2940 1180 0 0 {name=l569 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2900 1340 0 0 {name=g1n L=1 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2920 1310 2940 1310 {lab=ok}
C {lab_pin.sym} 2940 1310 0 0 {name=l570 lab=ok}
N 2880 1340 2860 1340 {lab=sua}
C {lab_pin.sym} 2860 1340 0 0 {name=l571 lab=sua}
N 2920 1370 2940 1370 {lab=vss}
C {lab_pin.sym} 2940 1370 0 0 {name=l572 lab=vss}
N 2920 1340 2940 1340 {lab=vss}
C {lab_pin.sym} 2940 1340 0 0 {name=l573 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2900 1500 0 0 {name=g2n L=1 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 2920 1470 2940 1470 {lab=ok}
C {lab_pin.sym} 2940 1470 0 0 {name=l574 lab=ok}
N 2880 1500 2860 1500 {lab=dv}
C {lab_pin.sym} 2860 1500 0 0 {name=l575 lab=dv}
N 2920 1530 2940 1530 {lab=vss}
C {lab_pin.sym} 2940 1530 0 0 {name=l576 lab=vss}
N 2920 1500 2940 1500 {lab=vss}
C {lab_pin.sym} 2940 1500 0 0 {name=l577 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2900 1660 0 0 {name=dsw L=0.5 W=2 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2920 1690 2940 1690 {lab=dvs}
C {lab_pin.sym} 2940 1690 0 0 {name=l578 lab=dvs}
N 2880 1660 2860 1660 {lab=ok}
C {lab_pin.sym} 2860 1660 0 0 {name=l579 lab=ok}
N 2920 1630 2940 1630 {lab=vdd}
C {lab_pin.sym} 2940 1630 0 0 {name=l580 lab=vdd}
N 2920 1660 2940 1660 {lab=vdd}
C {lab_pin.sym} 2940 1660 0 0 {name=l581 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2900 1820 0 0 {name=drs L=1 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 2920 1850 2940 1850 {lab=dv}
C {lab_pin.sym} 2940 1850 0 0 {name=l582 lab=dv}
N 2880 1820 2860 1820 {lab=okc}
C {lab_pin.sym} 2860 1820 0 0 {name=l583 lab=okc}
N 2920 1790 2940 1790 {lab=vdd}
C {lab_pin.sym} 2940 1790 0 0 {name=l584 lab=vdd}
N 2920 1820 2940 1820 {lab=vdd}
C {lab_pin.sym} 2940 1820 0 0 {name=l585 lab=vdd}
