* C3 one ss/-40/1.62 fs 4e+06 mut  asym r10c1
.lib $PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice ss
.temp -40
.subckt c3_comp inp inn clk q qb vdd vss
XT tl clk vss vss sky130_fd_pr__nfet_g5v0d10v5 W=5.0 L=0.5 nf=1 m=4
XM1 ap inp tl vss sky130_fd_pr__nfet_g5v0d10v5 W=5.5 L=0.5 nf=1 m=4
XM2 an inn tl vss sky130_fd_pr__nfet_g5v0d10v5 W=5.5 L=0.5 nf=1 m=4
XK1 dp vdd ap vss sky130_fd_pr__nfet_g5v0d10v5 W=5.0 L=0.5 nf=1 m=4
XK2 dn vdd an vss sky130_fd_pr__nfet_g5v0d10v5 W=5.0 L=0.5 nf=1 m=4
XP1 ap clk vdd vdd sky130_fd_pr__pfet_g5v0d10v5 W=2.0 L=0.5 nf=1 m=1
XP2 an clk vdd vdd sky130_fd_pr__pfet_g5v0d10v5 W=2.0 L=0.5 nf=1 m=1
XM3 op on dp vss sky130_fd_pr__nfet_01v8 W=4.0 L=0.5 nf=1 m=1
XM4 on op dn vss sky130_fd_pr__nfet_01v8 W=4.0 L=0.5 nf=1 m=1
XM5 op on vdd vdd sky130_fd_pr__pfet_01v8 W=4.0 L=0.5 nf=1 m=1
XM6 on op vdd vdd sky130_fd_pr__pfet_01v8 W=4.0 L=0.5 nf=1 m=1
XR0 op clk vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.3 nf=1 m=1
XR1 on clk vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.3 nf=1 m=1
XR2 dp clk vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XR3 dn clk vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XBo1n ob1 op vss vss sky130_fd_pr__nfet_01v8 W=0.5 L=0.15 nf=1 m=1
XBo1p ob1 op vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XBo2n ob2 ob1 vss vss sky130_fd_pr__nfet_01v8 W=0.5 L=0.15 nf=1 m=1
XBo2p ob2 ob1 vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XKPo op ob1 vdd vdd sky130_fd_pr__pfet_01v8 W=1.68 L=0.3 nf=1 m=1
XBn1n nb1 on vss vss sky130_fd_pr__nfet_01v8 W=0.5 L=0.15 nf=1 m=1
XBn1p nb1 on vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XBn2n nb2 nb1 vss vss sky130_fd_pr__nfet_01v8 W=0.5 L=0.15 nf=1 m=1
XBn2p nb2 nb1 vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XKPn on nb1 vdd vdd sky130_fd_pr__pfet_01v8 W=1.68 L=0.3 nf=1 m=1
XSq1 ql ob2 vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XSq2 ql qlb vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XSq3 ql ob2 sq vss sky130_fd_pr__nfet_01v8 W=1.0 L=0.15 nf=1 m=1
XSq4 sq qlb vss vss sky130_fd_pr__nfet_01v8 W=1.0 L=0.15 nf=1 m=1
XSq5 sq ob1 vss vss sky130_fd_pr__nfet_01v8 W=0.42 L=0.15 nf=1 m=1
XSb1 qlb nb2 vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XSb2 qlb ql vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XSb3 qlb nb2 sb vss sky130_fd_pr__nfet_01v8 W=1.0 L=0.15 nf=1 m=1
XSb4 sb ql vss vss sky130_fd_pr__nfet_01v8 W=1.0 L=0.15 nf=1 m=1
XSb5 sb nb1 vss vss sky130_fd_pr__nfet_01v8 W=0.42 L=0.15 nf=1 m=1
XOq1n qo1 ql vss vss sky130_fd_pr__nfet_01v8 W=0.5 L=0.15 nf=1 m=1
XOq1p qo1 ql vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XOq2n q qo1 vss vss sky130_fd_pr__nfet_01v8 W=2.0 L=0.15 nf=1 m=1
XOq2p q qo1 vdd vdd sky130_fd_pr__pfet_01v8 W=4.0 L=0.15 nf=1 m=1
XOb1n qbo1 qlb vss vss sky130_fd_pr__nfet_01v8 W=0.5 L=0.15 nf=1 m=1
XOb1p qbo1 qlb vdd vdd sky130_fd_pr__pfet_01v8 W=1.0 L=0.15 nf=1 m=1
XOb2n qb qbo1 vss vss sky130_fd_pr__nfet_01v8 W=2.0 L=0.15 nf=1 m=1
XOb2p qb qbo1 vdd vdd sky130_fd_pr__pfet_01v8 W=4.0 L=0.15 nf=1 m=1
.ends c3_comp
.options method=gear reltol=1e-5 vntol=1e-9 abstol=1e-14
VDDS vdds 0 1.62
RVDD vdds vdd 10
CDD vdd 0 2p
VCLK clkr 0 PULSE(0 1.62 2.000000e-08 0.1n 0.1n 1.124000e-07 2.500000e-07)
RCLK clkr clk 10
VXP sxp 0 1.500500000
RXP sxp x2p 22000.0
CXP x2p 0 7.07e-13
VXN sxn 0 1.499500000
RXN sxn x2n 18000.0
CXN x2n 0 6.930000000000001e-13
XC x2p x2n clk q qb vdd 0 c3_comp
CQ q 0 1e-13
CQB qb 0 1e-13
Bkd kd 0 V=abs(v(x2p)-v(x2n)-(0.001000000))
Bkc kc 0 V=abs((v(x2p)+v(x2n))/2-1.5)
Btmp tmp 0 V=temper
.ic v(xc.ql)=0.0 v(xc.qlb)=1.62
.control
tran 5p 1.947500e-07 0 1p
meas tran tq when v(q)=0.81 rise=1 td=2.000000e-08
meas tran q_end find v(q) at=1.315000e-07
meas tran qb_end find v(qb) at=1.315000e-07
meas tran kpk1 max v(kd) from=2.000000e-08 to=1.325000e-07
meas tran krec1 find v(kd) at=7.625000e-08
meas tran kpk2 max v(kd) from=1.325000e-07 to=1.947500e-07
meas tran krec2 find v(kd) at=1.887500e-07
meas tran kcm max v(kc) from=2.000000e-08 to=1.947500e-07
meas tran kcr1 find v(kc) at=7.625000e-08
meas tran kcr2 find v(kc) at=1.887500e-07
meas tran vddav avg v(vdd) from=1n to=1.947500e-07
meas tran tempr find v(tmp) at=1n
let tend = vecmax(time)
echo "RES tq $&tq"
echo "RES q_end $&q_end"
echo "RES qb_end $&qb_end"
echo "RES kpk1 $&kpk1"
echo "RES krec1 $&krec1"
echo "RES kpk2 $&kpk2"
echo "RES krec2 $&krec2"
echo "RES kcm $&kcm"
echo "RES kcr1 $&kcr1"
echo "RES kcr2 $&kcr2"
echo "RES vddav $&vddav"
echo "RES tempr $&tempr"
echo "RES tend $&tend"
.endc
.end
