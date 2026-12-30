* leak ff_110 noderate
.lib $PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice ff
.include $PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hvl/spice/sky130_fd_sc_hvl.spice
.temp 110
.option gmin=1e-15 reltol=1e-6 abstol=1e-16
Vdd vdd 0 3.6
Vvg vgx 0 1.2
Vam vgx vg 0
Vtp tp 0 1.2
Xsgn vg 0 tp 0 sky130_fd_pr__nfet_g5v0d10v5 w=5 l=0.5 m=1 ad=1.45 as=1.45 pd=10.58 ps=10.58
Vamc vgx vgc 0
Vicm1 vicm1 0 1.2
Xc1isl vgc 0 vicm1 0 sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Xc1cha vgc vdd gpa 0 sky130_fd_pr__nfet_g5v0d10v5 w=4 l=0.5 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
Cgpa gpa 0 1f
Xc1chb vgc 0 vicm1 0 sky130_fd_pr__nfet_g5v0d10v5 w=4 l=0.5 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
.dc Vtp 0.18 2.22 0.01
.control
set wr_singlescale
set wr_vecnames
set numdgt=12
run
wrdata leak_ff_110_x_noderate.csv v(tp) i(Vam) i(Vamc)
.endc
.end
