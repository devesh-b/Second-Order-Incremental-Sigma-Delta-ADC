v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
N -440 0 -400 0 {lab=ua0}
C {iopin.sym} -440 0 0 0 {name=p0 lab=ua0}
C {lab_pin.sym} -400 0 0 0 {name=lp0 lab=ua0}
N -440 40 -400 40 {lab=ua1}
C {iopin.sym} -440 40 0 0 {name=p1 lab=ua1}
C {lab_pin.sym} -400 40 0 0 {name=lp1 lab=ua1}
N -440 80 -400 80 {lab=ua2}
C {iopin.sym} -440 80 0 0 {name=p2 lab=ua2}
C {lab_pin.sym} -400 80 0 0 {name=lp2 lab=ua2}
N -440 120 -400 120 {lab=ua3}
C {iopin.sym} -440 120 0 0 {name=p3 lab=ua3}
C {lab_pin.sym} -400 120 0 0 {name=lp3 lab=ua3}
N -440 160 -400 160 {lab=VAPWR}
C {iopin.sym} -440 160 0 0 {name=p4 lab=VAPWR}
C {lab_pin.sym} -400 160 0 0 {name=lp4 lab=VAPWR}
N -440 200 -400 200 {lab=VDPWR}
C {iopin.sym} -440 200 0 0 {name=p5 lab=VDPWR}
C {lab_pin.sym} -400 200 0 0 {name=lp5 lab=VDPWR}
N -440 240 -400 240 {lab=VGND}
C {iopin.sym} -440 240 0 0 {name=p6 lab=VGND}
C {lab_pin.sym} -400 240 0 0 {name=lp6 lab=VGND}
N -440 280 -400 280 {lab=fs}
C {iopin.sym} -440 280 0 0 {name=p7 lab=fs}
C {lab_pin.sym} -400 280 0 0 {name=lp7 lab=fs}
N -440 320 -400 320 {lab=y}
C {iopin.sym} -440 320 0 0 {name=p8 lab=y}
C {lab_pin.sym} -400 320 0 0 {name=lp8 lab=y}
N -440 360 -400 360 {lab=swap}
C {iopin.sym} -440 360 0 0 {name=p9 lab=swap}
C {lab_pin.sym} -400 360 0 0 {name=lp9 lab=swap}
N -440 400 -400 400 {lab=short}
C {iopin.sym} -440 400 0 0 {name=p10 lab=short}
C {lab_pin.sym} -400 400 0 0 {name=lp10 lab=short}
N -440 440 -400 440 {lab=chop}
C {iopin.sym} -440 440 0 0 {name=p11 lab=chop}
C {lab_pin.sym} -400 440 0 0 {name=lp11 lab=chop}
N -440 480 -400 480 {lab=rst_analog}
C {iopin.sym} -440 480 0 0 {name=p12 lab=rst_analog}
C {lab_pin.sym} -400 480 0 0 {name=lp12 lab=rst_analog}
N -440 520 -400 520 {lab=order}
C {iopin.sym} -440 520 0 0 {name=p13 lab=order}
C {lab_pin.sym} -400 520 0 0 {name=lp13 lab=order}
N -440 560 -400 560 {lab=boost}
C {iopin.sym} -440 560 0 0 {name=p14 lab=boost}
C {lab_pin.sym} -400 560 0 0 {name=lp14 lab=boost}
N -440 600 -400 600 {lab=trim0}
C {iopin.sym} -440 600 0 0 {name=p15 lab=trim0}
C {lab_pin.sym} -400 600 0 0 {name=lp15 lab=trim0}
N -440 640 -400 640 {lab=trim1}
C {iopin.sym} -440 640 0 0 {name=p16 lab=trim1}
C {lab_pin.sym} -400 640 0 0 {name=lp16 lab=trim1}
N -440 680 -400 680 {lab=trim2}
C {iopin.sym} -440 680 0 0 {name=p17 lab=trim2}
C {lab_pin.sym} -400 680 0 0 {name=lp17 lab=trim2}
N -440 720 -400 720 {lab=comp_out}
C {iopin.sym} -440 720 0 0 {name=p18 lab=comp_out}
C {lab_pin.sym} -400 720 0 0 {name=lp18 lab=comp_out}
N -440 760 -400 760 {lab=bias_ok}
C {iopin.sym} -440 760 0 0 {name=p19 lab=bias_ok}
C {lab_pin.sym} -400 760 0 0 {name=lp19 lab=bias_ok}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 60 0 0 {name=sinpn L=0.5 W=12 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 30 140 30 {lab=ua0}
C {lab_pin.sym} 140 30 0 0 {name=l1 lab=ua0}
N 80 60 60 60 {lab=pas_t}
C {lab_pin.sym} 60 60 0 0 {name=l2 lab=pas_t}
N 120 90 140 90 {lab=b1p}
C {lab_pin.sym} 140 90 0 0 {name=l3 lab=b1p}
N 120 60 140 60 {lab=VGND}
C {lab_pin.sym} 140 60 0 0 {name=l4 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 220 0 0 {name=sinpp L=0.5 W=36 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 250 140 250 {lab=ua0}
C {lab_pin.sym} 140 250 0 0 {name=l5 lab=ua0}
N 80 220 60 220 {lab=pas_c}
C {lab_pin.sym} 60 220 0 0 {name=l6 lab=pas_c}
N 120 190 140 190 {lab=b1p}
C {lab_pin.sym} 140 190 0 0 {name=l7 lab=b1p}
N 120 220 140 220 {lab=VAPWR}
C {lab_pin.sym} 140 220 0 0 {name=l8 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 380 0 0 {name=sswpn L=0.5 W=12 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 350 140 350 {lab=ua1}
C {lab_pin.sym} 140 350 0 0 {name=l9 lab=ua1}
N 80 380 60 380 {lab=swp_t}
C {lab_pin.sym} 60 380 0 0 {name=l10 lab=swp_t}
N 120 410 140 410 {lab=b1p}
C {lab_pin.sym} 140 410 0 0 {name=l11 lab=b1p}
N 120 380 140 380 {lab=VGND}
C {lab_pin.sym} 140 380 0 0 {name=l12 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 540 0 0 {name=sswpp L=0.5 W=36 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 570 140 570 {lab=ua1}
C {lab_pin.sym} 140 570 0 0 {name=l13 lab=ua1}
N 80 540 60 540 {lab=swp_c}
C {lab_pin.sym} 60 540 0 0 {name=l14 lab=swp_c}
N 120 510 140 510 {lab=b1p}
C {lab_pin.sym} 140 510 0 0 {name=l15 lab=b1p}
N 120 540 140 540 {lab=VAPWR}
C {lab_pin.sym} 140 540 0 0 {name=l16 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 700 0 0 {name=sshpn L=0.5 W=12 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 670 140 670 {lab=vscm}
C {lab_pin.sym} 140 670 0 0 {name=l17 lab=vscm}
N 80 700 60 700 {lab=sho_t}
C {lab_pin.sym} 60 700 0 0 {name=l18 lab=sho_t}
N 120 730 140 730 {lab=b1p}
C {lab_pin.sym} 140 730 0 0 {name=l19 lab=b1p}
N 120 700 140 700 {lab=VGND}
C {lab_pin.sym} 140 700 0 0 {name=l20 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 860 0 0 {name=sshpp L=0.5 W=36 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 890 140 890 {lab=vscm}
C {lab_pin.sym} 140 890 0 0 {name=l21 lab=vscm}
N 80 860 60 860 {lab=sho_c}
C {lab_pin.sym} 60 860 0 0 {name=l22 lab=sho_c}
N 120 830 140 830 {lab=b1p}
C {lab_pin.sym} 140 830 0 0 {name=l23 lab=b1p}
N 120 860 140 860 {lab=VAPWR}
C {lab_pin.sym} 140 860 0 0 {name=l24 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 1020 0 0 {name=sdhpn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 990 140 990 {lab=ua2}
C {lab_pin.sym} 140 990 0 0 {name=l25 lab=ua2}
N 80 1020 60 1020 {lab=dh_t}
C {lab_pin.sym} 60 1020 0 0 {name=l26 lab=dh_t}
N 120 1050 140 1050 {lab=b1p}
C {lab_pin.sym} 140 1050 0 0 {name=l27 lab=b1p}
N 120 1020 140 1020 {lab=VGND}
C {lab_pin.sym} 140 1020 0 0 {name=l28 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 1180 0 0 {name=sdhpp L=0.5 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 1210 140 1210 {lab=ua2}
C {lab_pin.sym} 140 1210 0 0 {name=l29 lab=ua2}
N 80 1180 60 1180 {lab=dh_c}
C {lab_pin.sym} 60 1180 0 0 {name=l30 lab=dh_c}
N 120 1150 140 1150 {lab=b1p}
C {lab_pin.sym} 140 1150 0 0 {name=l31 lab=b1p}
N 120 1180 140 1180 {lab=VAPWR}
C {lab_pin.sym} 140 1180 0 0 {name=l32 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 1340 0 0 {name=sdlpn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 1310 140 1310 {lab=ua3}
C {lab_pin.sym} 140 1310 0 0 {name=l33 lab=ua3}
N 80 1340 60 1340 {lab=dl_t}
C {lab_pin.sym} 60 1340 0 0 {name=l34 lab=dl_t}
N 120 1370 140 1370 {lab=b1p}
C {lab_pin.sym} 140 1370 0 0 {name=l35 lab=b1p}
N 120 1340 140 1340 {lab=VGND}
C {lab_pin.sym} 140 1340 0 0 {name=l36 lab=VGND}
C {mim_cs.sym} 100 1500 0 0 {name=Xcs1p}
N 20 1520 0 1520 {lab=tp1p}
C {lab_pin.sym} 0 1520 0 0 {name=l37 lab=tp1p}
N 180 1520 200 1520 {lab=b1p}
C {lab_pin.sym} 200 1520 0 0 {name=l38 lab=b1p}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 1640 0 0 {name=sg1pn L=0.5 W=5 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 1610 140 1610 {lab=tp1p}
C {lab_pin.sym} 140 1610 0 0 {name=l39 lab=tp1p}
N 80 1640 60 1640 {lab=ie_t}
C {lab_pin.sym} 60 1640 0 0 {name=l40 lab=ie_t}
N 120 1670 140 1670 {lab=vg1p}
C {lab_pin.sym} 140 1670 0 0 {name=l41 lab=vg1p}
N 120 1640 140 1640 {lab=VGND}
C {lab_pin.sym} 140 1640 0 0 {name=l42 lab=VGND}
C {mim_cint1.sym} 100 1800 0 0 {name=Xci1p}
N 20 1820 0 1820 {lab=vg1p}
C {lab_pin.sym} 0 1820 0 0 {name=l43 lab=vg1p}
N 180 1820 200 1820 {lab=x1p}
C {lab_pin.sym} 200 1820 0 0 {name=l44 lab=x1p}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 1940 0 0 {name=s2inpn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 1910 140 1910 {lab=x1p}
C {lab_pin.sym} 140 1910 0 0 {name=l45 lab=x1p}
N 80 1940 60 1940 {lab=sl_t}
C {lab_pin.sym} 60 1940 0 0 {name=l46 lab=sl_t}
N 120 1970 140 1970 {lab=b2p}
C {lab_pin.sym} 140 1970 0 0 {name=l47 lab=b2p}
N 120 1940 140 1940 {lab=VGND}
C {lab_pin.sym} 140 1940 0 0 {name=l48 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 2100 0 0 {name=s2inpp L=0.5 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 2130 140 2130 {lab=x1p}
C {lab_pin.sym} 140 2130 0 0 {name=l49 lab=x1p}
N 80 2100 60 2100 {lab=sl_c}
C {lab_pin.sym} 60 2100 0 0 {name=l50 lab=sl_c}
N 120 2070 140 2070 {lab=b2p}
C {lab_pin.sym} 140 2070 0 0 {name=l51 lab=b2p}
N 120 2100 140 2100 {lab=VAPWR}
C {lab_pin.sym} 140 2100 0 0 {name=l52 lab=VAPWR}
C {mim_cs.sym} 100 2260 0 0 {name=Xcs2p}
N 20 2280 0 2280 {lab=tp2p}
C {lab_pin.sym} 0 2280 0 0 {name=l53 lab=tp2p}
N 180 2280 200 2280 {lab=b2p}
C {lab_pin.sym} 200 2280 0 0 {name=l54 lab=b2p}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 2400 0 0 {name=sg2pn L=0.5 W=5 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 2370 140 2370 {lab=tp2p}
C {lab_pin.sym} 140 2370 0 0 {name=l55 lab=tp2p}
N 80 2400 60 2400 {lab=ie_t}
C {lab_pin.sym} 60 2400 0 0 {name=l56 lab=ie_t}
N 120 2430 140 2430 {lab=vg2p}
C {lab_pin.sym} 140 2430 0 0 {name=l57 lab=vg2p}
N 120 2400 140 2400 {lab=VGND}
C {lab_pin.sym} 140 2400 0 0 {name=l58 lab=VGND}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 2560 0 0 {name=skhpn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 2530 140 2530 {lab=ua2}
C {lab_pin.sym} 140 2530 0 0 {name=l59 lab=ua2}
N 80 2560 60 2560 {lab=kh_t}
C {lab_pin.sym} 60 2560 0 0 {name=l60 lab=kh_t}
N 120 2590 140 2590 {lab=bkp}
C {lab_pin.sym} 140 2590 0 0 {name=l61 lab=bkp}
N 120 2560 140 2560 {lab=VGND}
C {lab_pin.sym} 140 2560 0 0 {name=l62 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 100 2720 0 0 {name=skhpp L=0.5 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 120 2750 140 2750 {lab=ua2}
C {lab_pin.sym} 140 2750 0 0 {name=l63 lab=ua2}
N 80 2720 60 2720 {lab=kh_c}
C {lab_pin.sym} 60 2720 0 0 {name=l64 lab=kh_c}
N 120 2690 140 2690 {lab=bkp}
C {lab_pin.sym} 140 2690 0 0 {name=l65 lab=bkp}
N 120 2720 140 2720 {lab=VAPWR}
C {lab_pin.sym} 140 2720 0 0 {name=l66 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 100 2880 0 0 {name=sklpn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 120 2850 140 2850 {lab=ua3}
C {lab_pin.sym} 140 2850 0 0 {name=l67 lab=ua3}
N 80 2880 60 2880 {lab=kl_t}
C {lab_pin.sym} 60 2880 0 0 {name=l68 lab=kl_t}
N 120 2910 140 2910 {lab=bkp}
C {lab_pin.sym} 140 2910 0 0 {name=l69 lab=bkp}
N 120 2880 140 2880 {lab=VGND}
C {lab_pin.sym} 140 2880 0 0 {name=l70 lab=VGND}
C {mim_ck2.sym} 500 60 0 0 {name=Xck2p}
N 420 80 400 80 {lab=tp2p}
C {lab_pin.sym} 400 80 0 0 {name=l71 lab=tp2p}
N 580 80 600 80 {lab=bkp}
C {lab_pin.sym} 600 80 0 0 {name=l72 lab=bkp}
C {mim_cint2.sym} 500 200 0 0 {name=Xci2p}
N 420 220 400 220 {lab=vg2p}
C {lab_pin.sym} 400 220 0 0 {name=l73 lab=vg2p}
N 580 220 600 220 {lab=x2p}
C {lab_pin.sym} 600 220 0 0 {name=l74 lab=x2p}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 340 0 0 {name=sinnn L=0.5 W=12 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 310 540 310 {lab=ua1}
C {lab_pin.sym} 540 310 0 0 {name=l75 lab=ua1}
N 480 340 460 340 {lab=pas_t}
C {lab_pin.sym} 460 340 0 0 {name=l76 lab=pas_t}
N 520 370 540 370 {lab=b1n}
C {lab_pin.sym} 540 370 0 0 {name=l77 lab=b1n}
N 520 340 540 340 {lab=VGND}
C {lab_pin.sym} 540 340 0 0 {name=l78 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 500 0 0 {name=sinnp L=0.5 W=36 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 530 540 530 {lab=ua1}
C {lab_pin.sym} 540 530 0 0 {name=l79 lab=ua1}
N 480 500 460 500 {lab=pas_c}
C {lab_pin.sym} 460 500 0 0 {name=l80 lab=pas_c}
N 520 470 540 470 {lab=b1n}
C {lab_pin.sym} 540 470 0 0 {name=l81 lab=b1n}
N 520 500 540 500 {lab=VAPWR}
C {lab_pin.sym} 540 500 0 0 {name=l82 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 660 0 0 {name=sswnn L=0.5 W=12 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 630 540 630 {lab=ua0}
C {lab_pin.sym} 540 630 0 0 {name=l83 lab=ua0}
N 480 660 460 660 {lab=swp_t}
C {lab_pin.sym} 460 660 0 0 {name=l84 lab=swp_t}
N 520 690 540 690 {lab=b1n}
C {lab_pin.sym} 540 690 0 0 {name=l85 lab=b1n}
N 520 660 540 660 {lab=VGND}
C {lab_pin.sym} 540 660 0 0 {name=l86 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 820 0 0 {name=sswnp L=0.5 W=36 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 850 540 850 {lab=ua0}
C {lab_pin.sym} 540 850 0 0 {name=l87 lab=ua0}
N 480 820 460 820 {lab=swp_c}
C {lab_pin.sym} 460 820 0 0 {name=l88 lab=swp_c}
N 520 790 540 790 {lab=b1n}
C {lab_pin.sym} 540 790 0 0 {name=l89 lab=b1n}
N 520 820 540 820 {lab=VAPWR}
C {lab_pin.sym} 540 820 0 0 {name=l90 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 980 0 0 {name=sshnn L=0.5 W=12 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 950 540 950 {lab=vscm}
C {lab_pin.sym} 540 950 0 0 {name=l91 lab=vscm}
N 480 980 460 980 {lab=sho_t}
C {lab_pin.sym} 460 980 0 0 {name=l92 lab=sho_t}
N 520 1010 540 1010 {lab=b1n}
C {lab_pin.sym} 540 1010 0 0 {name=l93 lab=b1n}
N 520 980 540 980 {lab=VGND}
C {lab_pin.sym} 540 980 0 0 {name=l94 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 1140 0 0 {name=sshnp L=0.5 W=36 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 1170 540 1170 {lab=vscm}
C {lab_pin.sym} 540 1170 0 0 {name=l95 lab=vscm}
N 480 1140 460 1140 {lab=sho_c}
C {lab_pin.sym} 460 1140 0 0 {name=l96 lab=sho_c}
N 520 1110 540 1110 {lab=b1n}
C {lab_pin.sym} 540 1110 0 0 {name=l97 lab=b1n}
N 520 1140 540 1140 {lab=VAPWR}
C {lab_pin.sym} 540 1140 0 0 {name=l98 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 1300 0 0 {name=sdhnn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 1270 540 1270 {lab=ua2}
C {lab_pin.sym} 540 1270 0 0 {name=l99 lab=ua2}
N 480 1300 460 1300 {lab=dl_t}
C {lab_pin.sym} 460 1300 0 0 {name=l100 lab=dl_t}
N 520 1330 540 1330 {lab=b1n}
C {lab_pin.sym} 540 1330 0 0 {name=l101 lab=b1n}
N 520 1300 540 1300 {lab=VGND}
C {lab_pin.sym} 540 1300 0 0 {name=l102 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 1460 0 0 {name=sdhnp L=0.5 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 1490 540 1490 {lab=ua2}
C {lab_pin.sym} 540 1490 0 0 {name=l103 lab=ua2}
N 480 1460 460 1460 {lab=dl_c}
C {lab_pin.sym} 460 1460 0 0 {name=l104 lab=dl_c}
N 520 1430 540 1430 {lab=b1n}
C {lab_pin.sym} 540 1430 0 0 {name=l105 lab=b1n}
N 520 1460 540 1460 {lab=VAPWR}
C {lab_pin.sym} 540 1460 0 0 {name=l106 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 1620 0 0 {name=sdlnn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 1590 540 1590 {lab=ua3}
C {lab_pin.sym} 540 1590 0 0 {name=l107 lab=ua3}
N 480 1620 460 1620 {lab=dh_t}
C {lab_pin.sym} 460 1620 0 0 {name=l108 lab=dh_t}
N 520 1650 540 1650 {lab=b1n}
C {lab_pin.sym} 540 1650 0 0 {name=l109 lab=b1n}
N 520 1620 540 1620 {lab=VGND}
C {lab_pin.sym} 540 1620 0 0 {name=l110 lab=VGND}
C {mim_cs.sym} 500 1780 0 0 {name=Xcs1n}
N 420 1800 400 1800 {lab=tp1n}
C {lab_pin.sym} 400 1800 0 0 {name=l111 lab=tp1n}
N 580 1800 600 1800 {lab=b1n}
C {lab_pin.sym} 600 1800 0 0 {name=l112 lab=b1n}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 1920 0 0 {name=sg1nn L=0.5 W=5 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 1890 540 1890 {lab=tp1n}
C {lab_pin.sym} 540 1890 0 0 {name=l113 lab=tp1n}
N 480 1920 460 1920 {lab=ie_t}
C {lab_pin.sym} 460 1920 0 0 {name=l114 lab=ie_t}
N 520 1950 540 1950 {lab=vg1n}
C {lab_pin.sym} 540 1950 0 0 {name=l115 lab=vg1n}
N 520 1920 540 1920 {lab=VGND}
C {lab_pin.sym} 540 1920 0 0 {name=l116 lab=VGND}
C {mim_cint1.sym} 500 2080 0 0 {name=Xci1n}
N 420 2100 400 2100 {lab=vg1n}
C {lab_pin.sym} 400 2100 0 0 {name=l117 lab=vg1n}
N 580 2100 600 2100 {lab=x1n}
C {lab_pin.sym} 600 2100 0 0 {name=l118 lab=x1n}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 2220 0 0 {name=s2innn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 2190 540 2190 {lab=x1n}
C {lab_pin.sym} 540 2190 0 0 {name=l119 lab=x1n}
N 480 2220 460 2220 {lab=sl_t}
C {lab_pin.sym} 460 2220 0 0 {name=l120 lab=sl_t}
N 520 2250 540 2250 {lab=b2n}
C {lab_pin.sym} 540 2250 0 0 {name=l121 lab=b2n}
N 520 2220 540 2220 {lab=VGND}
C {lab_pin.sym} 540 2220 0 0 {name=l122 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 2380 0 0 {name=s2innp L=0.5 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 2410 540 2410 {lab=x1n}
C {lab_pin.sym} 540 2410 0 0 {name=l123 lab=x1n}
N 480 2380 460 2380 {lab=sl_c}
C {lab_pin.sym} 460 2380 0 0 {name=l124 lab=sl_c}
N 520 2350 540 2350 {lab=b2n}
C {lab_pin.sym} 540 2350 0 0 {name=l125 lab=b2n}
N 520 2380 540 2380 {lab=VAPWR}
C {lab_pin.sym} 540 2380 0 0 {name=l126 lab=VAPWR}
C {mim_cs.sym} 500 2540 0 0 {name=Xcs2n}
N 420 2560 400 2560 {lab=tp2n}
C {lab_pin.sym} 400 2560 0 0 {name=l127 lab=tp2n}
N 580 2560 600 2560 {lab=b2n}
C {lab_pin.sym} 600 2560 0 0 {name=l128 lab=b2n}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 2680 0 0 {name=sg2nn L=0.5 W=5 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 2650 540 2650 {lab=tp2n}
C {lab_pin.sym} 540 2650 0 0 {name=l129 lab=tp2n}
N 480 2680 460 2680 {lab=ie_t}
C {lab_pin.sym} 460 2680 0 0 {name=l130 lab=ie_t}
N 520 2710 540 2710 {lab=vg2n}
C {lab_pin.sym} 540 2710 0 0 {name=l131 lab=vg2n}
N 520 2680 540 2680 {lab=VGND}
C {lab_pin.sym} 540 2680 0 0 {name=l132 lab=VGND}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 500 2840 0 0 {name=skhnn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 520 2810 540 2810 {lab=ua2}
C {lab_pin.sym} 540 2810 0 0 {name=l133 lab=ua2}
N 480 2840 460 2840 {lab=kl_t}
C {lab_pin.sym} 460 2840 0 0 {name=l134 lab=kl_t}
N 520 2870 540 2870 {lab=bkn}
C {lab_pin.sym} 540 2870 0 0 {name=l135 lab=bkn}
N 520 2840 540 2840 {lab=VGND}
C {lab_pin.sym} 540 2840 0 0 {name=l136 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 500 3000 0 0 {name=skhnp L=0.5 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 520 3030 540 3030 {lab=ua2}
C {lab_pin.sym} 540 3030 0 0 {name=l137 lab=ua2}
N 480 3000 460 3000 {lab=kl_c}
C {lab_pin.sym} 460 3000 0 0 {name=l138 lab=kl_c}
N 520 2970 540 2970 {lab=bkn}
C {lab_pin.sym} 540 2970 0 0 {name=l139 lab=bkn}
N 520 3000 540 3000 {lab=VAPWR}
C {lab_pin.sym} 540 3000 0 0 {name=l140 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 60 0 0 {name=sklnn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 30 940 30 {lab=ua3}
C {lab_pin.sym} 940 30 0 0 {name=l141 lab=ua3}
N 880 60 860 60 {lab=kh_t}
C {lab_pin.sym} 860 60 0 0 {name=l142 lab=kh_t}
N 920 90 940 90 {lab=bkn}
C {lab_pin.sym} 940 90 0 0 {name=l143 lab=bkn}
N 920 60 940 60 {lab=VGND}
C {lab_pin.sym} 940 60 0 0 {name=l144 lab=VGND}
C {mim_ck2.sym} 900 220 0 0 {name=Xck2n}
N 820 240 800 240 {lab=tp2n}
C {lab_pin.sym} 800 240 0 0 {name=l145 lab=tp2n}
N 980 240 1000 240 {lab=bkn}
C {lab_pin.sym} 1000 240 0 0 {name=l146 lab=bkn}
C {mim_cint2.sym} 900 360 0 0 {name=Xci2n}
N 820 380 800 380 {lab=vg2n}
C {lab_pin.sym} 800 380 0 0 {name=l147 lab=vg2n}
N 980 380 1000 380 {lab=x2n}
C {lab_pin.sym} 1000 380 0 0 {name=l148 lab=x2n}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 500 0 0 {name=stp1n L=0.5 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 470 940 470 {lab=tp1p}
C {lab_pin.sym} 940 470 0 0 {name=l149 lab=tp1p}
N 880 500 860 500 {lab=se_t}
C {lab_pin.sym} 860 500 0 0 {name=l150 lab=se_t}
N 920 530 940 530 {lab=tp1n}
C {lab_pin.sym} 940 530 0 0 {name=l151 lab=tp1n}
N 920 500 940 500 {lab=VGND}
C {lab_pin.sym} 940 500 0 0 {name=l152 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 660 0 0 {name=stp1p L=0.5 W=4 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 690 940 690 {lab=tp1p}
C {lab_pin.sym} 940 690 0 0 {name=l153 lab=tp1p}
N 880 660 860 660 {lab=se_c}
C {lab_pin.sym} 860 660 0 0 {name=l154 lab=se_c}
N 920 630 940 630 {lab=tp1n}
C {lab_pin.sym} 940 630 0 0 {name=l155 lab=tp1n}
N 920 660 940 660 {lab=VAPWR}
C {lab_pin.sym} 940 660 0 0 {name=l156 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 820 0 0 {name=s2cmn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 790 940 790 {lab=b2p}
C {lab_pin.sym} 940 790 0 0 {name=l157 lab=b2p}
N 880 820 860 820 {lab=il_t}
C {lab_pin.sym} 860 820 0 0 {name=l158 lab=il_t}
N 920 850 940 850 {lab=b2n}
C {lab_pin.sym} 940 850 0 0 {name=l159 lab=b2n}
N 920 820 940 820 {lab=VGND}
C {lab_pin.sym} 940 820 0 0 {name=l160 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 980 0 0 {name=s2cmp L=0.5 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 1010 940 1010 {lab=b2p}
C {lab_pin.sym} 940 1010 0 0 {name=l161 lab=b2p}
N 880 980 860 980 {lab=il_c}
C {lab_pin.sym} 860 980 0 0 {name=l162 lab=il_c}
N 920 950 940 950 {lab=b2n}
C {lab_pin.sym} 940 950 0 0 {name=l163 lab=b2n}
N 920 980 940 980 {lab=VAPWR}
C {lab_pin.sym} 940 980 0 0 {name=l164 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 1140 0 0 {name=stp2n L=0.5 W=2 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 1110 940 1110 {lab=tp2p}
C {lab_pin.sym} 940 1110 0 0 {name=l165 lab=tp2p}
N 880 1140 860 1140 {lab=se_t}
C {lab_pin.sym} 860 1140 0 0 {name=l166 lab=se_t}
N 920 1170 940 1170 {lab=tp2n}
C {lab_pin.sym} 940 1170 0 0 {name=l167 lab=tp2n}
N 920 1140 940 1140 {lab=VGND}
C {lab_pin.sym} 940 1140 0 0 {name=l168 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 1300 0 0 {name=stp2p L=0.5 W=4 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 1330 940 1330 {lab=tp2p}
C {lab_pin.sym} 940 1330 0 0 {name=l169 lab=tp2p}
N 880 1300 860 1300 {lab=se_c}
C {lab_pin.sym} 860 1300 0 0 {name=l170 lab=se_c}
N 920 1270 940 1270 {lab=tp2n}
C {lab_pin.sym} 940 1270 0 0 {name=l171 lab=tp2n}
N 920 1300 940 1300 {lab=VAPWR}
C {lab_pin.sym} 940 1300 0 0 {name=l172 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 1460 0 0 {name=sk0n L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 1430 940 1430 {lab=bkp}
C {lab_pin.sym} 940 1430 0 0 {name=l173 lab=bkp}
N 880 1460 860 1460 {lab=k0_t}
C {lab_pin.sym} 860 1460 0 0 {name=l174 lab=k0_t}
N 920 1490 940 1490 {lab=bkn}
C {lab_pin.sym} 940 1490 0 0 {name=l175 lab=bkn}
N 920 1460 940 1460 {lab=VGND}
C {lab_pin.sym} 940 1460 0 0 {name=l176 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 1620 0 0 {name=sk0p L=0.5 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 1650 940 1650 {lab=bkp}
C {lab_pin.sym} 940 1650 0 0 {name=l177 lab=bkp}
N 880 1620 860 1620 {lab=k0_c}
C {lab_pin.sym} 860 1620 0 0 {name=l178 lab=k0_c}
N 920 1590 940 1590 {lab=bkn}
C {lab_pin.sym} 940 1590 0 0 {name=l179 lab=bkn}
N 920 1620 940 1620 {lab=VAPWR}
C {lab_pin.sym} 940 1620 0 0 {name=l180 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 1780 0 0 {name=sr2n L=0.5 W=8 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 1750 940 1750 {lab=x2p}
C {lab_pin.sym} 940 1750 0 0 {name=l181 lab=x2p}
N 880 1780 860 1780 {lab=r2_t}
C {lab_pin.sym} 860 1780 0 0 {name=l182 lab=r2_t}
N 920 1810 940 1810 {lab=x2n}
C {lab_pin.sym} 940 1810 0 0 {name=l183 lab=x2n}
N 920 1780 940 1780 {lab=VGND}
C {lab_pin.sym} 940 1780 0 0 {name=l184 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 1940 0 0 {name=sr2p L=0.5 W=24 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 1970 940 1970 {lab=x2p}
C {lab_pin.sym} 940 1970 0 0 {name=l185 lab=x2p}
N 880 1940 860 1940 {lab=r2_c}
C {lab_pin.sym} 860 1940 0 0 {name=l186 lab=r2_c}
N 920 1910 940 1910 {lab=x2n}
C {lab_pin.sym} 940 1910 0 0 {name=l187 lab=x2n}
N 920 1940 940 1940 {lab=VAPWR}
C {lab_pin.sym} 940 1940 0 0 {name=l188 lab=VAPWR}
C {ota1.sym} 900 2100 0 0 {name=Xota1}
N 820 2120 800 2120 {lab=VAPWR}
C {lab_pin.sym} 800 2120 0 0 {name=l189 lab=VAPWR}
N 820 2140 800 2140 {lab=VGND}
C {lab_pin.sym} 800 2140 0 0 {name=l190 lab=VGND}
N 820 2160 800 2160 {lab=vg1n}
C {lab_pin.sym} 800 2160 0 0 {name=l191 lab=vg1n}
N 820 2180 800 2180 {lab=vg1p}
C {lab_pin.sym} 800 2180 0 0 {name=l192 lab=vg1p}
N 820 2200 800 2200 {lab=x1p}
C {lab_pin.sym} 800 2200 0 0 {name=l193 lab=x1p}
N 820 2220 800 2220 {lab=x1n}
C {lab_pin.sym} 800 2220 0 0 {name=l194 lab=x1n}
N 820 2240 800 2240 {lab=vicm}
C {lab_pin.sym} 800 2240 0 0 {name=l195 lab=vicm}
N 820 2260 800 2260 {lab=vocm}
C {lab_pin.sym} 800 2260 0 0 {name=l196 lab=vocm}
N 820 2280 800 2280 {lab=o1_ibtp}
C {lab_pin.sym} 800 2280 0 0 {name=l197 lab=o1_ibtp}
N 820 2300 800 2300 {lab=o1_ibn}
C {lab_pin.sym} 800 2300 0 0 {name=l198 lab=o1_ibn}
N 820 2320 800 2320 {lab=o1_ibp}
C {lab_pin.sym} 800 2320 0 0 {name=l199 lab=o1_ibp}
N 820 2340 800 2340 {lab=o1_ivbnc}
C {lab_pin.sym} 800 2340 0 0 {name=l200 lab=o1_ivbnc}
N 820 2360 800 2360 {lab=o1_ivbpc}
C {lab_pin.sym} 800 2360 0 0 {name=l201 lab=o1_ivbpc}
N 820 2380 800 2380 {lab=o1_ivbl0}
C {lab_pin.sym} 800 2380 0 0 {name=l202 lab=o1_ivbl0}
N 980 2120 1000 2120 {lab=chp}
C {lab_pin.sym} 1000 2120 0 0 {name=l203 lab=chp}
N 980 2140 1000 2140 {lab=chn}
C {lab_pin.sym} 1000 2140 0 0 {name=l204 lab=chn}
N 980 2160 1000 2160 {lab=chlp}
C {lab_pin.sym} 1000 2160 0 0 {name=l205 lab=chlp}
N 980 2180 1000 2180 {lab=chln}
C {lab_pin.sym} 1000 2180 0 0 {name=l206 lab=chln}
N 980 2200 1000 2200 {lab=isl}
C {lab_pin.sym} 1000 2200 0 0 {name=l207 lab=isl}
N 980 2220 1000 2220 {lab=il_t}
C {lab_pin.sym} 1000 2220 0 0 {name=l208 lab=il_t}
N 980 2240 1000 2240 {lab=il_c}
C {lab_pin.sym} 1000 2240 0 0 {name=l209 lab=il_c}
N 980 2260 1000 2260 {lab=sl_t}
C {lab_pin.sym} 1000 2260 0 0 {name=l210 lab=sl_t}
N 980 2280 1000 2280 {lab=sl_c}
C {lab_pin.sym} 1000 2280 0 0 {name=l211 lab=sl_c}
N 980 2300 1000 2300 {lab=rstb}
C {lab_pin.sym} 1000 2300 0 0 {name=l212 lab=rstb}
N 980 2320 1000 2320 {lab=vocm_rst}
C {lab_pin.sym} 1000 2320 0 0 {name=l213 lab=vocm_rst}
N 980 2340 1000 2340 {lab=bkon}
C {lab_pin.sym} 1000 2340 0 0 {name=l214 lab=bkon}
N 980 2360 1000 2360 {lab=bkoff}
C {lab_pin.sym} 1000 2360 0 0 {name=l215 lab=bkoff}
C {ota2.sym} 900 2500 0 0 {name=Xota2}
N 820 2520 800 2520 {lab=VAPWR}
C {lab_pin.sym} 800 2520 0 0 {name=l216 lab=VAPWR}
N 820 2540 800 2540 {lab=VGND}
C {lab_pin.sym} 800 2540 0 0 {name=l217 lab=VGND}
N 820 2560 800 2560 {lab=vg2n}
C {lab_pin.sym} 800 2560 0 0 {name=l218 lab=vg2n}
N 820 2580 800 2580 {lab=vg2p}
C {lab_pin.sym} 800 2580 0 0 {name=l219 lab=vg2p}
N 820 2600 800 2600 {lab=x2p}
C {lab_pin.sym} 800 2600 0 0 {name=l220 lab=x2p}
N 820 2620 800 2620 {lab=x2n}
C {lab_pin.sym} 800 2620 0 0 {name=l221 lab=x2n}
N 820 2640 800 2640 {lab=vicm}
C {lab_pin.sym} 800 2640 0 0 {name=l222 lab=vicm}
N 820 2660 800 2660 {lab=vocm}
C {lab_pin.sym} 800 2660 0 0 {name=l223 lab=vocm}
N 820 2680 800 2680 {lab=o1_ibtp}
C {lab_pin.sym} 800 2680 0 0 {name=l224 lab=o1_ibtp}
N 820 2700 800 2700 {lab=o1_ibn}
C {lab_pin.sym} 800 2700 0 0 {name=l225 lab=o1_ibn}
N 820 2720 800 2720 {lab=o1_ibp}
C {lab_pin.sym} 800 2720 0 0 {name=l226 lab=o1_ibp}
N 820 2740 800 2740 {lab=o1_ivbnc}
C {lab_pin.sym} 800 2740 0 0 {name=l227 lab=o1_ivbnc}
N 820 2760 800 2760 {lab=o1_ivbpc}
C {lab_pin.sym} 800 2760 0 0 {name=l228 lab=o1_ivbpc}
N 980 2520 1000 2520 {lab=o1_ivbl0}
C {lab_pin.sym} 1000 2520 0 0 {name=l229 lab=o1_ivbl0}
N 980 2540 1000 2540 {lab=chp}
C {lab_pin.sym} 1000 2540 0 0 {name=l230 lab=chp}
N 980 2560 1000 2560 {lab=chn}
C {lab_pin.sym} 1000 2560 0 0 {name=l231 lab=chn}
N 980 2580 1000 2580 {lab=chlp}
C {lab_pin.sym} 1000 2580 0 0 {name=l232 lab=chlp}
N 980 2600 1000 2600 {lab=chln}
C {lab_pin.sym} 1000 2600 0 0 {name=l233 lab=chln}
N 980 2620 1000 2620 {lab=r2_t}
C {lab_pin.sym} 1000 2620 0 0 {name=l234 lab=r2_t}
N 980 2640 1000 2640 {lab=il_t}
C {lab_pin.sym} 1000 2640 0 0 {name=l235 lab=il_t}
N 980 2660 1000 2660 {lab=il_c}
C {lab_pin.sym} 1000 2660 0 0 {name=l236 lab=il_c}
N 980 2680 1000 2680 {lab=sl_t}
C {lab_pin.sym} 1000 2680 0 0 {name=l237 lab=sl_t}
N 980 2700 1000 2700 {lab=sl_c}
C {lab_pin.sym} 1000 2700 0 0 {name=l238 lab=sl_c}
N 980 2720 1000 2720 {lab=rstb}
C {lab_pin.sym} 1000 2720 0 0 {name=l239 lab=rstb}
N 980 2740 1000 2740 {lab=vocm_rst}
C {lab_pin.sym} 1000 2740 0 0 {name=l240 lab=vocm_rst}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 2880 0 0 {name=sa8n L=0.5 W=8 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 2850 940 2850 {lab=x1p}
C {lab_pin.sym} 940 2850 0 0 {name=l241 lab=x1p}
N 880 2880 860 2880 {lab=isl}
C {lab_pin.sym} 860 2880 0 0 {name=l242 lab=isl}
N 920 2910 940 2910 {lab=x1n}
C {lab_pin.sym} 940 2910 0 0 {name=l243 lab=x1n}
N 920 2880 940 2880 {lab=VGND}
C {lab_pin.sym} 940 2880 0 0 {name=l244 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 60 0 0 {name=sa8p L=0.5 W=24 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 90 1340 90 {lab=x1p}
C {lab_pin.sym} 1340 90 0 0 {name=l245 lab=x1p}
N 1280 60 1260 60 {lab=rstb}
C {lab_pin.sym} 1260 60 0 0 {name=l246 lab=rstb}
N 1320 30 1340 30 {lab=x1n}
C {lab_pin.sym} 1340 30 0 0 {name=l247 lab=x1n}
N 1320 60 1340 60 {lab=VAPWR}
C {lab_pin.sym} 1340 60 0 0 {name=l248 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1300 220 0 0 {name=sct_pn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 1320 190 1340 190 {lab=b2p}
C {lab_pin.sym} 1340 190 0 0 {name=l249 lab=b2p}
N 1280 220 1260 220 {lab=isl}
C {lab_pin.sym} 1260 220 0 0 {name=l250 lab=isl}
N 1320 250 1340 250 {lab=vocm_rst}
C {lab_pin.sym} 1340 250 0 0 {name=l251 lab=vocm_rst}
N 1320 220 1340 220 {lab=VGND}
C {lab_pin.sym} 1340 220 0 0 {name=l252 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 380 0 0 {name=sct_pp L=0.5 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 410 1340 410 {lab=b2p}
C {lab_pin.sym} 1340 410 0 0 {name=l253 lab=b2p}
N 1280 380 1260 380 {lab=rstb}
C {lab_pin.sym} 1260 380 0 0 {name=l254 lab=rstb}
N 1320 350 1340 350 {lab=vocm_rst}
C {lab_pin.sym} 1340 350 0 0 {name=l255 lab=vocm_rst}
N 1320 380 1340 380 {lab=VAPWR}
C {lab_pin.sym} 1340 380 0 0 {name=l256 lab=VAPWR}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1300 540 0 0 {name=sct_nn L=0.5 W=4 nf=1 mult=1 model=nfet_g5v0d10v5 spiceprefix=X}
N 1320 510 1340 510 {lab=b2n}
C {lab_pin.sym} 1340 510 0 0 {name=l257 lab=b2n}
N 1280 540 1260 540 {lab=isl}
C {lab_pin.sym} 1260 540 0 0 {name=l258 lab=isl}
N 1320 570 1340 570 {lab=vocm_rst}
C {lab_pin.sym} 1340 570 0 0 {name=l259 lab=vocm_rst}
N 1320 540 1340 540 {lab=VGND}
C {lab_pin.sym} 1340 540 0 0 {name=l260 lab=VGND}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1300 700 0 0 {name=sct_np L=0.5 W=12 nf=1 mult=1 model=pfet_g5v0d10v5 spiceprefix=X}
N 1320 730 1340 730 {lab=b2n}
C {lab_pin.sym} 1340 730 0 0 {name=l261 lab=b2n}
N 1280 700 1260 700 {lab=rstb}
C {lab_pin.sym} 1260 700 0 0 {name=l262 lab=rstb}
N 1320 670 1340 670 {lab=vocm_rst}
C {lab_pin.sym} 1340 670 0 0 {name=l263 lab=vocm_rst}
N 1320 700 1340 700 {lab=VAPWR}
C {lab_pin.sym} 1340 700 0 0 {name=l264 lab=VAPWR}
C {vocm_rst_buf.sym} 1300 860 0 0 {name=Xvbuf}
N 1220 880 1200 880 {lab=VAPWR}
C {lab_pin.sym} 1200 880 0 0 {name=l265 lab=VAPWR}
N 1220 900 1200 900 {lab=VGND}
C {lab_pin.sym} 1200 900 0 0 {name=l266 lab=VGND}
N 1220 920 1200 920 {lab=vocm}
C {lab_pin.sym} 1200 920 0 0 {name=l267 lab=vocm}
N 1220 940 1200 940 {lab=vocm_rst}
C {lab_pin.sym} 1200 940 0 0 {name=l268 lab=vocm_rst}
N 1380 880 1400 880 {lab=o1_ibn}
C {lab_pin.sym} 1400 880 0 0 {name=l269 lab=o1_ibn}
N 1380 900 1400 900 {lab=c6_env}
C {lab_pin.sym} 1400 900 0 0 {name=l270 lab=c6_env}
N 1380 920 1400 920 {lab=boost}
C {lab_pin.sym} 1400 920 0 0 {name=l271 lab=boost}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1300 1060 0 0 {name=vrd W=11 L=11 MF=80 model=cap_mim_m3_1 spiceprefix=X}
N 1300 1030 1300 1010 {lab=vocm_rst}
C {lab_pin.sym} 1300 1010 0 0 {name=l272 lab=vocm_rst}
N 1300 1090 1300 1110 {lab=VGND}
C {lab_pin.sym} 1300 1110 0 0 {name=l273 lab=VGND}
C {c3_comp.sym} 1300 1220 0 0 {name=Xcmp}
N 1220 1240 1200 1240 {lab=x2p}
C {lab_pin.sym} 1200 1240 0 0 {name=l274 lab=x2p}
N 1220 1260 1200 1260 {lab=x2n}
C {lab_pin.sym} 1200 1260 0 0 {name=l275 lab=x2n}
N 1220 1280 1200 1280 {lab=phc}
C {lab_pin.sym} 1200 1280 0 0 {name=l276 lab=phc}
N 1220 1300 1200 1300 {lab=comp_out}
C {lab_pin.sym} 1200 1300 0 0 {name=l277 lab=comp_out}
N 1380 1240 1400 1240 {lab=qb}
C {lab_pin.sym} 1400 1240 0 0 {name=l278 lab=qb}
N 1380 1260 1400 1260 {lab=VDPWR}
C {lab_pin.sym} 1400 1260 0 0 {name=l279 lab=VDPWR}
N 1380 1280 1400 1280 {lab=VGND}
C {lab_pin.sym} 1400 1280 0 0 {name=l280 lab=VGND}
C {cells/sky130_fd_sc_hd__nand2_1.sym} 1300 1420 0 0 {name=Xdec}
N 1220 1440 1200 1440 {lab=comp_out}
C {lab_pin.sym} 1200 1440 0 0 {name=l281 lab=comp_out}
N 1220 1460 1200 1460 {lab=qb}
C {lab_pin.sym} 1200 1460 0 0 {name=l282 lab=qb}
N 1220 1480 1200 1480 {lab=VGND}
C {lab_pin.sym} 1200 1480 0 0 {name=l283 lab=VGND}
N 1220 1500 1200 1500 {lab=VGND}
C {lab_pin.sym} 1200 1500 0 0 {name=l284 lab=VGND}
N 1380 1440 1400 1440 {lab=VDPWR}
C {lab_pin.sym} 1400 1440 0 0 {name=l285 lab=VDPWR}
N 1380 1460 1400 1460 {lab=VDPWR}
C {lab_pin.sym} 1400 1460 0 0 {name=l286 lab=VDPWR}
N 1380 1480 1400 1480 {lab=dec}
C {lab_pin.sym} 1400 1480 0 0 {name=l287 lab=dec}
C {c4_gen.sym} 1300 1620 0 0 {name=Xgen}
N 1220 1640 1200 1640 {lab=VAPWR}
C {lab_pin.sym} 1200 1640 0 0 {name=l288 lab=VAPWR}
N 1220 1660 1200 1660 {lab=VDPWR}
C {lab_pin.sym} 1200 1660 0 0 {name=l289 lab=VDPWR}
N 1220 1680 1200 1680 {lab=VGND}
C {lab_pin.sym} 1200 1680 0 0 {name=l290 lab=VGND}
N 1220 1700 1200 1700 {lab=fs}
C {lab_pin.sym} 1200 1700 0 0 {name=l291 lab=fs}
N 1220 1720 1200 1720 {lab=y}
C {lab_pin.sym} 1200 1720 0 0 {name=l292 lab=y}
N 1220 1740 1200 1740 {lab=swap}
C {lab_pin.sym} 1200 1740 0 0 {name=l293 lab=swap}
N 1220 1760 1200 1760 {lab=short}
C {lab_pin.sym} 1200 1760 0 0 {name=l294 lab=short}
N 1220 1780 1200 1780 {lab=chop}
C {lab_pin.sym} 1200 1780 0 0 {name=l295 lab=chop}
N 1220 1800 1200 1800 {lab=rst_analog}
C {lab_pin.sym} 1200 1800 0 0 {name=l296 lab=rst_analog}
N 1220 1820 1200 1820 {lab=order}
C {lab_pin.sym} 1200 1820 0 0 {name=l297 lab=order}
N 1220 1840 1200 1840 {lab=dec}
C {lab_pin.sym} 1200 1840 0 0 {name=l298 lab=dec}
N 1220 1860 1200 1860 {lab=ie_t}
C {lab_pin.sym} 1200 1860 0 0 {name=l299 lab=ie_t}
N 1220 1880 1200 1880 {lab=ie_c}
C {lab_pin.sym} 1200 1880 0 0 {name=l300 lab=ie_c}
N 1220 1900 1200 1900 {lab=il_t}
C {lab_pin.sym} 1200 1900 0 0 {name=l301 lab=il_t}
N 1220 1920 1200 1920 {lab=il_c}
C {lab_pin.sym} 1200 1920 0 0 {name=l302 lab=il_c}
N 1220 1940 1200 1940 {lab=se_t}
C {lab_pin.sym} 1200 1940 0 0 {name=l303 lab=se_t}
N 1220 1960 1200 1960 {lab=se_c}
C {lab_pin.sym} 1200 1960 0 0 {name=l304 lab=se_c}
N 1220 1980 1200 1980 {lab=sl_t}
C {lab_pin.sym} 1200 1980 0 0 {name=l305 lab=sl_t}
N 1220 2000 1200 2000 {lab=sl_c}
C {lab_pin.sym} 1200 2000 0 0 {name=l306 lab=sl_c}
N 1220 2020 1200 2020 {lab=pas_t}
C {lab_pin.sym} 1200 2020 0 0 {name=l307 lab=pas_t}
N 1220 2040 1200 2040 {lab=pas_c}
C {lab_pin.sym} 1200 2040 0 0 {name=l308 lab=pas_c}
N 1220 2060 1200 2060 {lab=swp_t}
C {lab_pin.sym} 1200 2060 0 0 {name=l309 lab=swp_t}
N 1220 2080 1200 2080 {lab=swp_c}
C {lab_pin.sym} 1200 2080 0 0 {name=l310 lab=swp_c}
N 1380 1640 1400 1640 {lab=sho_t}
C {lab_pin.sym} 1400 1640 0 0 {name=l311 lab=sho_t}
N 1380 1660 1400 1660 {lab=sho_c}
C {lab_pin.sym} 1400 1660 0 0 {name=l312 lab=sho_c}
N 1380 1680 1400 1680 {lab=dh_t}
C {lab_pin.sym} 1400 1680 0 0 {name=l313 lab=dh_t}
N 1380 1700 1400 1700 {lab=dh_c}
C {lab_pin.sym} 1400 1700 0 0 {name=l314 lab=dh_c}
N 1380 1720 1400 1720 {lab=dl_t}
C {lab_pin.sym} 1400 1720 0 0 {name=l315 lab=dl_t}
N 1380 1740 1400 1740 {lab=dl_c}
C {lab_pin.sym} 1400 1740 0 0 {name=l316 lab=dl_c}
N 1380 1760 1400 1760 {lab=kh_t}
C {lab_pin.sym} 1400 1760 0 0 {name=l317 lab=kh_t}
N 1380 1780 1400 1780 {lab=kh_c}
C {lab_pin.sym} 1400 1780 0 0 {name=l318 lab=kh_c}
N 1380 1800 1400 1800 {lab=kl_t}
C {lab_pin.sym} 1400 1800 0 0 {name=l319 lab=kl_t}
N 1380 1820 1400 1820 {lab=kl_c}
C {lab_pin.sym} 1400 1820 0 0 {name=l320 lab=kl_c}
N 1380 1840 1400 1840 {lab=k0_t}
C {lab_pin.sym} 1400 1840 0 0 {name=l321 lab=k0_t}
N 1380 1860 1400 1860 {lab=k0_c}
C {lab_pin.sym} 1400 1860 0 0 {name=l322 lab=k0_c}
N 1380 1880 1400 1880 {lab=r2_t}
C {lab_pin.sym} 1400 1880 0 0 {name=l323 lab=r2_t}
N 1380 1900 1400 1900 {lab=r2_c}
C {lab_pin.sym} 1400 1900 0 0 {name=l324 lab=r2_c}
N 1380 1920 1400 1920 {lab=isl}
C {lab_pin.sym} 1400 1920 0 0 {name=l325 lab=isl}
N 1380 1940 1400 1940 {lab=rstb}
C {lab_pin.sym} 1400 1940 0 0 {name=l326 lab=rstb}
N 1380 1960 1400 1960 {lab=chp}
C {lab_pin.sym} 1400 1960 0 0 {name=l327 lab=chp}
N 1380 1980 1400 1980 {lab=chn}
C {lab_pin.sym} 1400 1980 0 0 {name=l328 lab=chn}
N 1380 2000 1400 2000 {lab=chlp}
C {lab_pin.sym} 1400 2000 0 0 {name=l329 lab=chlp}
N 1380 2020 1400 2020 {lab=chln}
C {lab_pin.sym} 1400 2020 0 0 {name=l330 lab=chln}
N 1380 2040 1400 2040 {lab=phc}
C {lab_pin.sym} 1400 2040 0 0 {name=l331 lab=phc}
N 1380 2060 1400 2060 {lab=pwrok}
C {lab_pin.sym} 1400 2060 0 0 {name=l332 lab=pwrok}
N 1380 2080 1400 2080 {lab=fsh}
C {lab_pin.sym} 1400 2080 0 0 {name=l333 lab=fsh}
C {c6_bias.sym} 1300 2200 0 0 {name=Xbias}
N 1220 2220 1200 2220 {lab=VAPWR}
C {lab_pin.sym} 1200 2220 0 0 {name=l334 lab=VAPWR}
N 1220 2240 1200 2240 {lab=VGND}
C {lab_pin.sym} 1200 2240 0 0 {name=l335 lab=VGND}
N 1220 2260 1200 2260 {lab=VDPWR}
C {lab_pin.sym} 1200 2260 0 0 {name=l336 lab=VDPWR}
N 1220 2280 1200 2280 {lab=boost}
C {lab_pin.sym} 1200 2280 0 0 {name=l337 lab=boost}
N 1220 2300 1200 2300 {lab=trim0}
C {lab_pin.sym} 1200 2300 0 0 {name=l338 lab=trim0}
N 1220 2320 1200 2320 {lab=trim1}
C {lab_pin.sym} 1200 2320 0 0 {name=l339 lab=trim1}
N 1220 2340 1200 2340 {lab=trim2}
C {lab_pin.sym} 1200 2340 0 0 {name=l340 lab=trim2}
N 1220 2360 1200 2360 {lab=o1_ibtp}
C {lab_pin.sym} 1200 2360 0 0 {name=l341 lab=o1_ibtp}
N 1380 2220 1400 2220 {lab=o1_ibn}
C {lab_pin.sym} 1400 2220 0 0 {name=l342 lab=o1_ibn}
N 1380 2240 1400 2240 {lab=o1_ibp}
C {lab_pin.sym} 1400 2240 0 0 {name=l343 lab=o1_ibp}
N 1380 2260 1400 2260 {lab=o1_ivbl0}
C {lab_pin.sym} 1400 2260 0 0 {name=l344 lab=o1_ivbl0}
N 1380 2280 1400 2280 {lab=bkon}
C {lab_pin.sym} 1400 2280 0 0 {name=l345 lab=bkon}
N 1380 2300 1400 2300 {lab=bkoff}
C {lab_pin.sym} 1400 2300 0 0 {name=l346 lab=bkoff}
N 1380 2320 1400 2320 {lab=ok}
C {lab_pin.sym} 1400 2320 0 0 {name=l347 lab=ok}
N 1380 2340 1400 2340 {lab=c6_env}
C {lab_pin.sym} 1400 2340 0 0 {name=l348 lab=c6_env}
C {c5c7_ref.sym} 1300 2480 0 0 {name=Xref}
N 1220 2500 1200 2500 {lab=ua2}
C {lab_pin.sym} 1200 2500 0 0 {name=l349 lab=ua2}
N 1220 2520 1200 2520 {lab=VGND}
C {lab_pin.sym} 1200 2520 0 0 {name=l350 lab=VGND}
N 1220 2540 1200 2540 {lab=vocm}
C {lab_pin.sym} 1200 2540 0 0 {name=l351 lab=vocm}
N 1380 2500 1400 2500 {lab=vicm}
C {lab_pin.sym} 1400 2500 0 0 {name=l352 lab=vicm}
N 1380 2520 1400 2520 {lab=vscm}
C {lab_pin.sym} 1400 2520 0 0 {name=l353 lab=vscm}
C {cells/sky130_fd_sc_hvl__lsbufhv2lv_1.sym} 1300 2660 0 0 {name=Xlsok}
N 1220 2680 1200 2680 {lab=ok}
C {lab_pin.sym} 1200 2680 0 0 {name=l354 lab=ok}
N 1220 2700 1200 2700 {lab=VDPWR}
C {lab_pin.sym} 1200 2700 0 0 {name=l355 lab=VDPWR}
N 1220 2720 1200 2720 {lab=VGND}
C {lab_pin.sym} 1200 2720 0 0 {name=l356 lab=VGND}
N 1220 2740 1200 2740 {lab=VGND}
C {lab_pin.sym} 1200 2740 0 0 {name=l357 lab=VGND}
N 1380 2680 1400 2680 {lab=VAPWR}
C {lab_pin.sym} 1400 2680 0 0 {name=l358 lab=VAPWR}
N 1380 2700 1400 2700 {lab=VAPWR}
C {lab_pin.sym} 1400 2700 0 0 {name=l359 lab=VAPWR}
N 1380 2720 1400 2720 {lab=bias_ok}
C {lab_pin.sym} 1400 2720 0 0 {name=l360 lab=bias_ok}
