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
N -440 80 -400 80 {lab=in}
C {iopin.sym} -440 80 0 0 {name=p2 lab=in}
C {lab_pin.sym} -400 80 0 0 {name=lp2 lab=in}
N -440 120 -400 120 {lab=out}
C {iopin.sym} -440 120 0 0 {name=p3 lab=out}
C {lab_pin.sym} -400 120 0 0 {name=lp3 lab=out}
N -440 160 -400 160 {lab=ibn}
C {iopin.sym} -440 160 0 0 {name=p4 lab=ibn}
C {lab_pin.sym} -400 160 0 0 {name=lp4 lab=ibn}
N -440 200 -400 200 {lab=hold}
C {iopin.sym} -440 200 0 0 {name=p5 lab=hold}
C {lab_pin.sym} -400 200 0 0 {name=lp5 lab=hold}
N -440 240 -400 240 {lab=boost}
C {iopin.sym} -440 240 0 0 {name=p6 lab=boost}
C {lab_pin.sym} -400 240 0 0 {name=lp6 lab=boost}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 60 0 0 {name=h L=0.5 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 90 140 90 {lab=b}
C {lab_pin.sym} 140 90 0 0 {name=l1 lab=b}
N 80 60 60 60 {lab=hold}
C {lab_pin.sym} 60 60 0 0 {name=l2 lab=hold}
N 120 30 140 30 {lab=vdd}
C {lab_pin.sym} 140 30 0 0 {name=l3 lab=vdd}
N 120 60 140 60 {lab=vdd}
C {lab_pin.sym} 140 60 0 0 {name=l4 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 220 0 0 {name=bkp L=0.5 W=1 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 250 140 250 {lab=ibn}
C {lab_pin.sym} 140 250 0 0 {name=l5 lab=ibn}
N 80 220 60 220 {lab=boost}
C {lab_pin.sym} 60 220 0 0 {name=l6 lab=boost}
N 120 190 140 190 {lab=ibk}
C {lab_pin.sym} 140 190 0 0 {name=l7 lab=ibk}
N 120 220 140 220 {lab=ibn}
C {lab_pin.sym} 140 220 0 0 {name=l8 lab=ibn}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 380 0 0 {name=bkn L=0.5 W=1 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 350 140 350 {lab=ibk}
C {lab_pin.sym} 140 350 0 0 {name=l9 lab=ibk}
N 80 380 60 380 {lab=boost}
C {lab_pin.sym} 60 380 0 0 {name=l10 lab=boost}
N 120 410 140 410 {lab=vss}
C {lab_pin.sym} 140 410 0 0 {name=l11 lab=vss}
N 120 380 140 380 {lab=vss}
C {lab_pin.sym} 140 380 0 0 {name=l12 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 540 0 0 {name=tk L=16 W=2.25 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 510 140 510 {lab=tl}
C {lab_pin.sym} 140 510 0 0 {name=l13 lab=tl}
N 80 540 60 540 {lab=ibk}
C {lab_pin.sym} 60 540 0 0 {name=l14 lab=ibk}
N 120 570 140 570 {lab=vss}
C {lab_pin.sym} 140 570 0 0 {name=l15 lab=vss}
N 120 540 140 540 {lab=vss}
C {lab_pin.sym} 140 540 0 0 {name=l16 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 700 0 0 {name=7k L=8 W=2.25 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 670 140 670 {lab=out}
C {lab_pin.sym} 140 670 0 0 {name=l17 lab=out}
N 80 700 60 700 {lab=ibk}
C {lab_pin.sym} 60 700 0 0 {name=l18 lab=ibk}
N 120 730 140 730 {lab=vss}
C {lab_pin.sym} 140 730 0 0 {name=l19 lab=vss}
N 120 700 140 700 {lab=vss}
C {lab_pin.sym} 140 700 0 0 {name=l20 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 860 0 0 {name=7xk L=24 W=2.25 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 830 140 830 {lab=out}
C {lab_pin.sym} 140 830 0 0 {name=l21 lab=out}
N 80 860 60 860 {lab=ibk}
C {lab_pin.sym} 60 860 0 0 {name=l22 lab=ibk}
N 120 890 140 890 {lab=vss}
C {lab_pin.sym} 140 890 0 0 {name=l23 lab=vss}
N 120 860 140 860 {lab=vss}
C {lab_pin.sym} 140 860 0 0 {name=l24 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 1020 0 0 {name=7x L=24 W=2.25 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 990 140 990 {lab=out}
C {lab_pin.sym} 140 990 0 0 {name=l25 lab=out}
N 80 1020 60 1020 {lab=ibn}
C {lab_pin.sym} 60 1020 0 0 {name=l26 lab=ibn}
N 120 1050 140 1050 {lab=vss}
C {lab_pin.sym} 140 1050 0 0 {name=l27 lab=vss}
N 120 1020 140 1020 {lab=vss}
C {lab_pin.sym} 140 1020 0 0 {name=l28 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 1180 0 0 {name=t L=16 W=2.25 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 1150 140 1150 {lab=tl}
C {lab_pin.sym} 140 1150 0 0 {name=l29 lab=tl}
N 80 1180 60 1180 {lab=ibn}
C {lab_pin.sym} 60 1180 0 0 {name=l30 lab=ibn}
N 120 1210 140 1210 {lab=vss}
C {lab_pin.sym} 140 1210 0 0 {name=l31 lab=vss}
N 120 1180 140 1180 {lab=vss}
C {lab_pin.sym} 140 1180 0 0 {name=l32 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 1340 0 0 {name=1 L=4.9 W=9.8 nf=1 mult=2 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 1310 140 1310 {lab=a}
C {lab_pin.sym} 140 1310 0 0 {name=l33 lab=a}
N 80 1340 60 1340 {lab=out}
C {lab_pin.sym} 60 1340 0 0 {name=l34 lab=out}
N 120 1370 140 1370 {lab=tl}
C {lab_pin.sym} 140 1370 0 0 {name=l35 lab=tl}
N 120 1340 140 1340 {lab=vss}
C {lab_pin.sym} 140 1340 0 0 {name=l36 lab=vss}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 1500 0 0 {name=2 L=4.9 W=9.8 nf=1 mult=2 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 1470 140 1470 {lab=b}
C {lab_pin.sym} 140 1470 0 0 {name=l37 lab=b}
N 80 1500 60 1500 {lab=in}
C {lab_pin.sym} 60 1500 0 0 {name=l38 lab=in}
N 120 1530 140 1530 {lab=tl}
C {lab_pin.sym} 140 1530 0 0 {name=l39 lab=tl}
N 120 1500 140 1500 {lab=vss}
C {lab_pin.sym} 140 1500 0 0 {name=l40 lab=vss}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 1660 0 0 {name=3 L=8 W=5 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 1690 140 1690 {lab=a}
C {lab_pin.sym} 140 1690 0 0 {name=l41 lab=a}
N 80 1660 60 1660 {lab=a}
C {lab_pin.sym} 60 1660 0 0 {name=l42 lab=a}
N 120 1630 140 1630 {lab=vdd}
C {lab_pin.sym} 140 1630 0 0 {name=l43 lab=vdd}
N 120 1660 140 1660 {lab=vdd}
C {lab_pin.sym} 140 1660 0 0 {name=l44 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 1820 0 0 {name=4 L=8 W=5 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 1850 140 1850 {lab=b}
C {lab_pin.sym} 140 1850 0 0 {name=l45 lab=b}
N 80 1820 60 1820 {lab=a}
C {lab_pin.sym} 60 1820 0 0 {name=l46 lab=a}
N 120 1790 140 1790 {lab=vdd}
C {lab_pin.sym} 140 1790 0 0 {name=l47 lab=vdd}
N 120 1820 140 1820 {lab=vdd}
C {lab_pin.sym} 140 1820 0 0 {name=l48 lab=vdd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 1980 0 0 {name=6 L=4 W=15 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 2010 140 2010 {lab=out}
C {lab_pin.sym} 140 2010 0 0 {name=l49 lab=out}
N 80 1980 60 1980 {lab=b}
C {lab_pin.sym} 60 1980 0 0 {name=l50 lab=b}
N 120 1950 140 1950 {lab=vdd}
C {lab_pin.sym} 140 1950 0 0 {name=l51 lab=vdd}
N 120 1980 140 1980 {lab=vdd}
C {lab_pin.sym} 140 1980 0 0 {name=l52 lab=vdd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 2140 0 0 {name=7 L=8 W=2.25 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 2110 140 2110 {lab=out}
C {lab_pin.sym} 140 2110 0 0 {name=l53 lab=out}
N 80 2140 60 2140 {lab=ibn}
C {lab_pin.sym} 60 2140 0 0 {name=l54 lab=ibn}
N 120 2170 140 2170 {lab=vss}
C {lab_pin.sym} 140 2170 0 0 {name=l55 lab=vss}
N 120 2140 140 2140 {lab=vss}
C {lab_pin.sym} 140 2140 0 0 {name=l56 lab=vss}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 100 2300 0 0 {name=z1 L=34.5 mult=1 model=res_xhigh_po_0p69 spiceprefix=X}
N 100 2270 100 2250 {lab=b}
C {lab_pin.sym} 100 2250 0 0 {name=l57 lab=b}
N 100 2330 100 2350 {lab=zn1}
C {lab_pin.sym} 100 2350 0 0 {name=l58 lab=zn1}
N 80 2300 60 2300 {lab=vss}
C {lab_pin.sym} 60 2300 0 0 {name=l59 lab=vss}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 100 2460 0 0 {name=z2 L=34.5 mult=1 model=res_xhigh_po_0p69 spiceprefix=X}
N 100 2430 100 2410 {lab=zn1}
C {lab_pin.sym} 100 2410 0 0 {name=l60 lab=zn1}
N 100 2490 100 2510 {lab=zn2}
C {lab_pin.sym} 100 2510 0 0 {name=l61 lab=zn2}
N 80 2460 60 2460 {lab=vss}
C {lab_pin.sym} 60 2460 0 0 {name=l62 lab=vss}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 100 2620 0 0 {name=z3 L=34.5 mult=1 model=res_xhigh_po_0p69 spiceprefix=X}
N 100 2590 100 2570 {lab=zn2}
C {lab_pin.sym} 100 2570 0 0 {name=l63 lab=zn2}
N 100 2650 100 2670 {lab=zn3}
C {lab_pin.sym} 100 2670 0 0 {name=l64 lab=zn3}
N 80 2620 60 2620 {lab=vss}
C {lab_pin.sym} 60 2620 0 0 {name=l65 lab=vss}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 100 2780 0 0 {name=z4 L=34.5 mult=1 model=res_xhigh_po_0p69 spiceprefix=X}
N 100 2750 100 2730 {lab=zn3}
C {lab_pin.sym} 100 2730 0 0 {name=l66 lab=zn3}
N 100 2810 100 2830 {lab=zn4}
C {lab_pin.sym} 100 2830 0 0 {name=l67 lab=zn4}
N 80 2780 60 2780 {lab=vss}
C {lab_pin.sym} 60 2780 0 0 {name=l68 lab=vss}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 100 2940 0 0 {name=z5 L=34.5 mult=1 model=res_xhigh_po_0p69 spiceprefix=X}
N 100 2910 100 2890 {lab=zn4}
C {lab_pin.sym} 100 2890 0 0 {name=l69 lab=zn4}
N 100 2970 100 2990 {lab=zn5}
C {lab_pin.sym} 100 2990 0 0 {name=l70 lab=zn5}
N 80 2940 60 2940 {lab=vss}
C {lab_pin.sym} 60 2940 0 0 {name=l71 lab=vss}
C {sky130_fd_pr/res_xhigh_po_0p69.sym} 500 60 0 0 {name=z6 L=34.5 mult=1 model=res_xhigh_po_0p69 spiceprefix=X}
N 500 30 500 10 {lab=zn5}
C {lab_pin.sym} 500 10 0 0 {name=l72 lab=zn5}
N 500 90 500 110 {lab=cz}
C {lab_pin.sym} 500 110 0 0 {name=l73 lab=cz}
N 480 60 460 60 {lab=vss}
C {lab_pin.sym} 460 60 0 0 {name=l74 lab=vss}
C {sky130_fd_pr/cap_mim_m3_1.sym} 500 220 0 0 {name=c W=11 L=11 MF=6 model=cap_mim_m3_1 spiceprefix=X}
N 500 190 500 170 {lab=cz}
C {lab_pin.sym} 500 170 0 0 {name=l75 lab=cz}
N 500 250 500 270 {lab=out}
C {lab_pin.sym} 500 270 0 0 {name=l76 lab=out}
