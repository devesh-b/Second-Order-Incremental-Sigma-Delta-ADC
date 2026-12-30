* c2_bench tran_tt27_b1
.lib $PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice tt
.temp 27
.option gmin=1e-15 method=gear reltol=1e-5 abstol=1e-12 vntol=1e-8 chgtol=1e-16
Vicm vicm 0 1.2
Vocm vocm 0 1.5
Vhv hv 0 3.3
Vlv lv 0 1.8
Vph1 ph1 0 PULSE(0 3.3 6.25e-09 0.5n 0.5n 1.12e-07 2.5e-07)
Vph1b ph1b 0 PULSE(3.3 0 6.25e-09 0.5n 0.5n 1.12e-07 2.5e-07)
Vph2 ph2 0 PULSE(0 3.3 1.3125e-07 0.5n 0.5n 1.12e-07 2.5e-07)
Vph2b ph2b 0 PULSE(3.3 0 1.3125e-07 0.5n 0.5n 1.12e-07 2.5e-07)
* OTA1 (cmfb=sc, mut=mm3)
.subckt ota1 vdd vss inp inn outp outn vicm vocm ibtp ibn ibp ivbnc ivbpc ivbl0 chp chn chlp chln isl ph1 ph1b ph2 ph2b rstb vocm_rst
Xmtr ibtp ibtp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=3.75 l=6 m=4 ad=1.087 as=1.087 pd=8.08 ps=8.08
Xmnr ibn ibn vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=4 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmplr ibp ibp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2.5 l=4 m=4 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmbpd ivbpc ivbpc vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=1.5 l=15 m=4 ad=0.435 as=0.435 pd=3.58 ps=3.58
Xmbpds ivbpc gbk vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=1.5 l=15 m=3 ad=0.435 as=0.435 pd=3.58 ps=3.58
Xmbnd ivbnc ivbnc vss vss sky130_fd_pr__nfet_g5v0d10v5 w=1.25 l=16 m=1 ad=0.3625 as=0.3625 pd=3.08 ps=3.08
XSbkn gbk vdd ivbpc vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSbkp gbk vss ivbpc vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Xmbku gbk vdd vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Xmrcp rcb ibp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2.5 l=4 m=1 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmrcb rcb rcb vss vss sky130_fd_pr__nfet_g5v0d10v5 w=0.47 l=16 m=1 ad=0.1363 as=0.1363 pd=1.52 ps=1.52
Xmrt ivbpc ibtp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=3.75 l=6 m=2 ad=1.087 as=1.087 pd=8.08 ps=8.08
Xmrnc ivbpc rcb rnd vss sky130_fd_pr__nfet_g5v0d10v5 w=5 l=2 m=1 ad=1.45 as=1.45 pd=10.58 ps=10.58
Xmrn rnd ibn vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=4 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmbpx ivbnc ivbpc vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=0.75 l=15 m=4 ad=0.2175 as=0.2175 pd=2.08 ps=2.08
Xmbpxs ivbnc gbk vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=0.75 l=15 m=3 ad=0.2175 as=0.2175 pd=2.08 ps=2.08
Xmbl0 ivbl0 ivbl0 vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=1.875 l=2 m=1 ad=0.5437 as=0.5437 pd=4.33 ps=4.33
XSci1 inp chp gp vss sky130_fd_pr__nfet_g5v0d10v5 w=4 l=0.5 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
XSci2 inn chp gm vss sky130_fd_pr__nfet_g5v0d10v5 w=4 l=0.5 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
XSci3 inp chn gm vss sky130_fd_pr__nfet_g5v0d10v5 w=4 l=0.5 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
XSci4 inn chn gp vss sky130_fd_pr__nfet_g5v0d10v5 w=4 l=0.5 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
XSisl1 inp isl vicm vss sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSisl2 inn isl vicm vss sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Xmt tail ibtp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=3.75 l=6 m=32 ad=1.087 as=1.087 pd=8.08 ps=8.08
Xmin1 da gpm tail tail sky130_fd_pr__pfet_01v8 w=10 l=0.5 m=12 ad=2.9 as=2.9 pd=20.58 ps=20.58
Xmin2 db gm tail tail sky130_fd_pr__pfet_01v8 w=10 l=0.5 m=12 ad=2.9 as=2.9 pd=20.58 ps=20.58
Xmpp1 fa vss da da sky130_fd_pr__pfet_g5v0d10v5 w=5 l=0.5 m=2 ad=1.45 as=1.45 pd=10.58 ps=10.58
Xmpp2 fb vss db db sky130_fd_pr__pfet_g5v0d10v5 w=5 l=0.5 m=2 ad=1.45 as=1.45 pd=10.58 ps=10.58
Xmn1 fa ibn vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=32 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmn2 fb ibn vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=32 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
XScf1 fa chlp xa vss sky130_fd_pr__nfet_01v8 w=4 l=0.15 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
XScf2 fb chlp xb vss sky130_fd_pr__nfet_01v8 w=4 l=0.15 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
XScf3 fa chln xb vss sky130_fd_pr__nfet_01v8 w=4 l=0.15 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
XScf4 fb chln xa vss sky130_fd_pr__nfet_01v8 w=4 l=0.15 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
Xmnc1 outn ivbnc xa vss sky130_fd_pr__nfet_g5v0d10v5 w=5 l=2 m=4 ad=1.45 as=1.45 pd=10.58 ps=10.58
Xmnc2 outp ivbnc xb vss sky130_fd_pr__nfet_g5v0d10v5 w=5 l=2 m=4 ad=1.45 as=1.45 pd=10.58 ps=10.58
Xmpc1 outn ivbpc sa sa sky130_fd_pr__pfet_g5v0d10v5 w=5 l=2 m=16 ad=1.45 as=1.45 pd=10.58 ps=10.58
Xmpc2 outp ivbpc sb sb sky130_fd_pr__pfet_g5v0d10v5 w=5 l=2 m=16 ad=1.45 as=1.45 pd=10.58 ps=10.58
Xmpl1 sa ibp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2.5 l=4 m=32 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmpl2 sb ibp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2.5 l=4 m=32 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmplc1 sa ctl vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=1.875 l=2 m=8 ad=0.5437 as=0.5437 pd=4.33 ps=4.33
Xmplc2 sb ctl vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=1.875 l=2 m=8 ad=0.5437 as=0.5437 pd=4.33 ps=4.33
Vmm gpm gp 0.00657267
Ccp outp ctl 1.003e-13
Ccn outn ctl 9.97e-14
Xmrst ctl rstb vclr vdd sky130_fd_pr__pfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
Xmrsb bli rstb vclr vdd sky130_fd_pr__pfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
Xmcd vclr vclr vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=1.875 l=2 m=13 ad=0.5437 as=0.5437 pd=4.33 ps=4.33
Xmcs csd ibc vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=8 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmce csd rstb vclr vdd sky130_fd_pr__pfet_g5v0d10v5 w=8 l=0.5 m=1 ad=2.32 as=2.32 pd=16.58 ps=16.58
Xmlp ibc ibp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2.5 l=4 m=2 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmld ibc ibc vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=1 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmrin rst rstb vss vss sky130_fd_pr__nfet_g5v0d10v5 w=0.42 l=0.5 m=1 ad=0.1218 as=0.1218 pd=1.42 ps=1.42
Xmrip rst rstb vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=0.84 l=0.5 m=1 ad=0.2436 as=0.2436 pd=2.26 ps=2.26
Xmrsopn outp rst vocm_rst vss sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Xmrsonn outn rst vocm_rst vss sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Xmrsopp outp rstb vocm_rst vdd sky130_fd_pr__pfet_g5v0d10v5 w=4 l=0.5 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
Xmrsonp outn rstb vocm_rst vdd sky130_fd_pr__pfet_g5v0d10v5 w=4 l=0.5 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
Xmit cit ibn vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=1 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmia1 cid ctl cit vss sky130_fd_pr__nfet_g5v0d10v5 w=2.5 l=14 m=2 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmia2 bli bli cit vss sky130_fd_pr__nfet_g5v0d10v5 w=2.5 l=14 m=2 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmil1 cid cid vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=3 l=16 m=2 ad=0.87 as=0.87 pd=6.58 ps=6.58
Xmil2 bli cid vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=3 l=16 m=2 ad=0.87 as=0.87 pd=6.58 ps=6.58
Cint bli vdd 2e-12
Crp rap rbp 5.02121e-14
XSr1apn rap ph1 vocm vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr1app rap ph1b vocm vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr1bpn rbp ph1 bli vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr1bpp rbp ph1b bli vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr2apn rap ph2 outp vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr2app rap ph2b outp vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr2bpn rbp ph2 ctl vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr2bpp rbp ph2b ctl vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Crn ran rbn 4.97879e-14
XSr1ann ran ph1 vocm vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr1anp ran ph1b vocm vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr1bnn rbn ph1 bli vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr1bnp rbn ph1b bli vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr2ann ran ph2 outn vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr2anp ran ph2b outn vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr2bnn rbn ph2 ctl vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr2bnp rbn ph2b ctl vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
.ends ota1

* OTA2 (cmfb=sc, mut=None, chop=False, vt=yes)
.subckt ota2 vdd vss inp inn outp outn vicm vocm ibtp ibn ibp ivbnc ivbpc ivbl0 chp chn chlp chln isl ph1 ph1b ph2 ph2b rstb vocm_rst
XSisl1 inp isl vicm vss sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSisl2 inn isl vicm vss sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Xmt tail ibtp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=3.75 l=6 m=18 ad=1.087 as=1.087 pd=8.08 ps=8.08
Xmin1 da g_min1 tail tail sky130_fd_pr__pfet_01v8 w=10 l=0.5 m=7 ad=2.9 as=2.9 pd=20.58 ps=20.58
Vvt_min1 g_min1 gp 0.00860565
Xmin2 db gm tail tail sky130_fd_pr__pfet_01v8 w=10 l=0.5 m=7 ad=2.9 as=2.9 pd=20.58 ps=20.58
Xmpp1 fa vss da da sky130_fd_pr__pfet_g5v0d10v5 w=5.625 l=0.5 m=1 ad=1.631 as=1.631 pd=11.83 ps=11.83
Xmpp2 fb vss db db sky130_fd_pr__pfet_g5v0d10v5 w=5.625 l=0.5 m=1 ad=1.631 as=1.631 pd=11.83 ps=11.83
Xmn1 fa ibn vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=18 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmn2 fb ibn vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=18 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmnc1 outn ivbnc xa vss sky130_fd_pr__nfet_g5v0d10v5 w=5.625 l=2 m=2 ad=1.631 as=1.631 pd=11.83 ps=11.83
Xmnc2 outp ivbnc xb vss sky130_fd_pr__nfet_g5v0d10v5 w=5.625 l=2 m=2 ad=1.631 as=1.631 pd=11.83 ps=11.83
Xmpc1 outn ivbpc sa sa sky130_fd_pr__pfet_g5v0d10v5 w=5 l=2 m=9 ad=1.45 as=1.45 pd=10.58 ps=10.58
Xmpc2 outp ivbpc sb sb sky130_fd_pr__pfet_g5v0d10v5 w=5 l=2 m=9 ad=1.45 as=1.45 pd=10.58 ps=10.58
Xmpl1 sa ibp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2.5 l=4 m=18 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmpl2 sb ibp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2.5 l=4 m=18 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmplc1 sa ctl vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2.1 l=2 m=4 ad=0.609 as=0.609 pd=4.78 ps=4.78
Xmplc2 sb ctl vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2.1 l=2 m=4 ad=0.609 as=0.609 pd=4.78 ps=4.78
Ccp outp ctl 1e-13
Ccn outn ctl 1e-13
Xmrst ctl rstb vclr vdd sky130_fd_pr__pfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
Xmrsb bli rstb vclr vdd sky130_fd_pr__pfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
Xmcd vclr vclr vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=1.875 l=2 m=19 ad=0.5437 as=0.5437 pd=4.33 ps=4.33
Xmcs csd ibc vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=12 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmce csd rstb vclr vdd sky130_fd_pr__pfet_g5v0d10v5 w=8 l=0.5 m=1 ad=2.32 as=2.32 pd=16.58 ps=16.58
Xmlp ibc ibp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=2.5 l=4 m=2 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmld ibc ibc vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=1 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmrin rst rstb vss vss sky130_fd_pr__nfet_g5v0d10v5 w=0.42 l=0.5 m=1 ad=0.1218 as=0.1218 pd=1.42 ps=1.42
Xmrip rst rstb vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=0.84 l=0.5 m=1 ad=0.2436 as=0.2436 pd=2.26 ps=2.26
Xmrsopn outp rst vocm_rst vss sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Xmrsonn outn rst vocm_rst vss sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Xmrsopp outp rstb vocm_rst vdd sky130_fd_pr__pfet_g5v0d10v5 w=4 l=0.5 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
Xmrsonp outn rstb vocm_rst vdd sky130_fd_pr__pfet_g5v0d10v5 w=4 l=0.5 m=1 ad=1.16 as=1.16 pd=8.58 ps=8.58
Xmit cit ibn vss vss sky130_fd_pr__nfet_g5v0d10v5 w=2.25 l=8 m=1 ad=0.6525 as=0.6525 pd=5.08 ps=5.08
Xmia1 cid ctl cit vss sky130_fd_pr__nfet_g5v0d10v5 w=2.5 l=14 m=2 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmia2 bli bli cit vss sky130_fd_pr__nfet_g5v0d10v5 w=2.5 l=14 m=2 ad=0.725 as=0.725 pd=5.58 ps=5.58
Xmil1 cid cid vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=3 l=16 m=2 ad=0.87 as=0.87 pd=6.58 ps=6.58
Xmil2 bli cid vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=3 l=16 m=2 ad=0.87 as=0.87 pd=6.58 ps=6.58
Cint bli vdd 2e-12
Crp rap rbp 5e-14
XSr1apn rap ph1 vocm vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr1app rap ph1b vocm vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr1bpn rbp ph1 bli vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr1bpp rbp ph1b bli vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr2apn rap ph2 outp vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr2app rap ph2b outp vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr2bpn rbp ph2 ctl vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr2bpp rbp ph2b ctl vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Crn ran rbn 5e-14
XSr1ann ran ph1 vocm vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr1anp ran ph1b vocm vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr1bnn rbn ph1 bli vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr1bnp rbn ph1b bli vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr2ann ran ph2 outn vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr2anp ran ph2b outn vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSr2bnn rbn ph2 ctl vss sky130_fd_pr__nfet_g5v0d10v5 w=1 l=0.5 m=1 ad=0.29 as=0.29 pd=2.58 ps=2.58
XSr2bnp rbn ph2b ctl vdd sky130_fd_pr__pfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Vwi1 inp gp 0
Vwi2 inn gm 0
Vwf1 fa xa 0
Vwf2 fb xb 0
.ends ota2

Vdd1_a vdd1_a 0 3.3
Vdd2_a vdd2_a 0 3.3
Iibtp_a ibtp_a 0 4.71287e-06
Iibn_a 0 ibn_a 6.24375e-06
Iibp_a ibp_a 0 2.94844e-06
Iivbnc_a 0 ivbnc_a 0
Iivbpc_a ivbpc_a 0 0
Iivbl0_a ivbl0_a 0 9.82813e-07
Xo1_a vdd1_a 0 i1p_a i1n_a o1p_a o1n_a vicm vocm ibtp_a ibn_a ibp_a ivbnc_a ivbpc_a ivbl0_a hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm ota1
Xo2_a vdd2_a 0 i2p_a i2n_a o2p_a o2n_a vicm vocm ibtp_a ibn_a ibp_a ivbnc_a ivbpc_a ivbl0_a hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm ota2
Vs1p_a s1p_a 0 PWL(0 1.2 1.00625e-06 1.2 1.00725e-06 0.22 2.00625e-06 0.22 2.00725e-06 2.18 3.00625e-06 2.18 3.00725e-06 0.22)
Vs1n_a s1n_a 0 PWL(0 1.2 1.00625e-06 1.2 1.00725e-06 2.18 2.00625e-06 2.18 2.00725e-06 0.22 3.00625e-06 0.22 3.00725e-06 2.18)
Vs2p_a s2p_a 0 PWL(0 1.2)
Vs2n_a s2n_a 0 PWL(0 1.2)
Cin1p_a s1p_a i1p_a 5e-13
Cin1n_a s1n_a i1n_a 5e-13
Cf1p_a o1p_a i1n_a 4e-12
Cf1n_a o1n_a i1p_a 4e-12
Efb1p_a fb1p_a vicm o1p_a vocm 1
Efb1n_a fb1n_a vicm o1n_a vocm 1
Rfb1p_a fb1p_a i1n_a 1e9
Rfb1n_a fb1n_a i1p_a 1e9
Cl1p_a o1p_a 0 5.2e-13
Cl1n_a o1n_a 0 5.2e-13
Cin2p_a s2p_a i2p_a 5e-13
Cin2n_a s2n_a i2n_a 5e-13
Cf2p_a o2p_a i2n_a 1e-12
Cf2n_a o2n_a i2p_a 1e-12
Efb2p_a fb2p_a vicm o2p_a vocm 1
Efb2n_a fb2n_a vicm o2n_a vocm 1
Rfb2p_a fb2p_a i2n_a 1e9
Rfb2n_a fb2n_a i2p_a 1e9
Cl2p_a o2p_a 0 7e-14
Cl2n_a o2n_a 0 7e-14
Ck2p_a i2p_a vicm 2.5e-13
Ck2n_a i2n_a vicm 2.5e-13
Vdd1_b vdd1_b 0 3.3
Vdd2_b vdd2_b 0 3.3
Iibtp_b ibtp_b 0 4.71287e-06
Iibn_b 0 ibn_b 6.24375e-06
Iibp_b ibp_b 0 2.94844e-06
Iivbnc_b 0 ivbnc_b 0
Iivbpc_b ivbpc_b 0 0
Iivbl0_b ivbl0_b 0 9.82813e-07
Xo1_b vdd1_b 0 i1p_b i1n_b o1p_b o1n_b vicm vocm ibtp_b ibn_b ibp_b ivbnc_b ivbpc_b ivbl0_b hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm ota1
Xo2_b vdd2_b 0 i2p_b i2n_b o2p_b o2n_b vicm vocm ibtp_b ibn_b ibp_b ivbnc_b ivbpc_b ivbl0_b hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm ota2
Vs1p_b s1p_b 0 PWL(0 1.2 1.00625e-06 1.2 1.00725e-06 0.22 2.00625e-06 0.22 2.00725e-06 2.18 3.00625e-06 2.18 3.00725e-06 0.22)
Vs1n_b s1n_b 0 PWL(0 1.2 1.00625e-06 1.2 1.00725e-06 2.18 2.00625e-06 2.18 2.00725e-06 0.22 3.00625e-06 0.22 3.00725e-06 2.18)
Vs2p_b s2p_b 0 PWL(0 1.2 1.13125e-06 1.2 1.13225e-06 0.64 2.13125e-06 0.64 2.13225e-06 1.76 3.13125e-06 1.76 3.13225e-06 0.64)
Vs2n_b s2n_b 0 PWL(0 1.2 1.13125e-06 1.2 1.13225e-06 1.76 2.13125e-06 1.76 2.13225e-06 0.64 3.13125e-06 0.64 3.13225e-06 1.76)
Cin1p_b s1p_b i1p_b 5e-13
Cin1n_b s1n_b i1n_b 5e-13
Cf1p_b o1p_b i1n_b 4e-12
Cf1n_b o1n_b i1p_b 4e-12
Efb1p_b fb1p_b vicm o1p_b vocm 1
Efb1n_b fb1n_b vicm o1n_b vocm 1
Rfb1p_b fb1p_b i1n_b 1e9
Rfb1n_b fb1n_b i1p_b 1e9
Cl1p_b o1p_b 0 5.2e-13
Cl1n_b o1n_b 0 5.2e-13
Cin2p_b s2p_b i2p_b 5e-13
Cin2n_b s2n_b i2n_b 5e-13
Cf2p_b o2p_b i2n_b 1e-12
Cf2n_b o2n_b i2p_b 1e-12
Efb2p_b fb2p_b vicm o2p_b vocm 1
Efb2n_b fb2n_b vicm o2n_b vocm 1
Rfb2p_b fb2p_b i2n_b 1e9
Rfb2n_b fb2n_b i2p_b 1e9
Cl2p_b o2p_b 0 7e-14
Cl2n_b o2n_b 0 7e-14
Ck2p_b i2p_b vicm 2.5e-13
Ck2n_b i2n_b vicm 2.5e-13
Vdd1_c vdd1_c 0 3.3
Vdd2_c vdd2_c 0 3.3
Iibtp_c ibtp_c 0 4.71287e-06
Iibn_c 0 ibn_c 6.24375e-06
Iibp_c ibp_c 0 2.94844e-06
Iivbnc_c 0 ivbnc_c 0
Iivbpc_c ivbpc_c 0 0
Iivbl0_c ivbl0_c 0 9.82813e-07
Xo1_c vdd1_c 0 i1p_c i1n_c o1p_c o1n_c vicm vocm ibtp_c ibn_c ibp_c ivbnc_c ivbpc_c ivbl0_c hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm ota1
Xo2_c vdd2_c 0 i2p_c i2n_c o2p_c o2n_c vicm vocm ibtp_c ibn_c ibp_c ivbnc_c ivbpc_c ivbl0_c hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm ota2
Vs1p_c s1p_c 0 PWL(0 1.2)
Vs1n_c s1n_c 0 PWL(0 1.2)
Vs2p_c s2p_c 0 PWL(0 1.2 1.13125e-06 1.2 1.13225e-06 0.64 2.13125e-06 0.64 2.13225e-06 1.76 3.13125e-06 1.76 3.13225e-06 0.64)
Vs2n_c s2n_c 0 PWL(0 1.2 1.13125e-06 1.2 1.13225e-06 1.76 2.13125e-06 1.76 2.13225e-06 0.64 3.13125e-06 0.64 3.13225e-06 1.76)
Cin1p_c s1p_c i1p_c 5e-13
Cin1n_c s1n_c i1n_c 5e-13
Cf1p_c o1p_c i1n_c 4e-12
Cf1n_c o1n_c i1p_c 4e-12
Efb1p_c fb1p_c vicm o1p_c vocm 1
Efb1n_c fb1n_c vicm o1n_c vocm 1
Rfb1p_c fb1p_c i1n_c 1e9
Rfb1n_c fb1n_c i1p_c 1e9
Cl1p_c o1p_c 0 5.2e-13
Cl1n_c o1n_c 0 5.2e-13
Cin2p_c s2p_c i2p_c 5e-13
Cin2n_c s2n_c i2n_c 5e-13
Cf2p_c o2p_c i2n_c 1e-12
Cf2n_c o2n_c i2p_c 1e-12
Efb2p_c fb2p_c vicm o2p_c vocm 1
Efb2n_c fb2n_c vicm o2n_c vocm 1
Rfb2p_c fb2p_c i2n_c 1e9
Rfb2n_c fb2n_c i2p_c 1e9
Cl2p_c o2p_c 0 7e-14
Cl2n_c o2n_c 0 7e-14
Ck2p_c i2p_c vicm 2.5e-13
Ck2n_c i2n_c vicm 2.5e-13
Ikp_c o2p_c 0 PULSE(0 3.318e-05 4.00625e-06 0.2n 0.2n 0.8n 2.5e-07)
Ikn_c o2n_c 0 PULSE(0 3.318e-05 4.00625e-06 0.2n 0.2n 0.8n 2.5e-07)
Vdd1_d vdd1_d 0 3.3
Vdd2_d vdd2_d 0 3.3
Iibtp_d ibtp_d 0 4.71287e-06
Iibn_d 0 ibn_d 6.24375e-06
Iibp_d ibp_d 0 2.94844e-06
Iivbnc_d 0 ivbnc_d 0
Iivbpc_d ivbpc_d 0 0
Iivbl0_d ivbl0_d 0 9.82813e-07
Xo1_d vdd1_d 0 i1p_d i1n_d o1p_d o1n_d vicm vocm ibtp_d ibn_d ibp_d ivbnc_d ivbpc_d ivbl0_d hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm ota1
Xo2_d vdd2_d 0 i2p_d i2n_d o2p_d o2n_d vicm vocm ibtp_d ibn_d ibp_d ivbnc_d ivbpc_d ivbl0_d hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm ota2
Vs1p_d s1p_d 0 PWL(0 1.2 1.00625e-06 1.2 1.00725e-06 0.22 2.00625e-06 0.22 2.00725e-06 2.18 3.00625e-06 2.18 3.00725e-06 0.22)
Vs1n_d s1n_d 0 PWL(0 1.2 1.00625e-06 1.2 1.00725e-06 2.18 2.00625e-06 2.18 2.00725e-06 0.22 3.00625e-06 0.22 3.00725e-06 2.18)
Vs2p_d s2p_d 0 PWL(0 1.2)
Vs2n_d s2n_d 0 PWL(0 1.2)
Cin1p_d s1p_d i1p_d 5e-13
Cin1n_d s1n_d i1n_d 5e-13
Cf1p_d o1p_d i1n_d 4e-12
Cf1n_d o1n_d i1p_d 4e-12
Efb1p_d fb1p_d vicm o1p_d vocm 1
Efb1n_d fb1n_d vicm o1n_d vocm 1
Rfb1p_d fb1p_d i1n_d 1e9
Rfb1n_d fb1n_d i1p_d 1e9
Cl1p_d o1p_d 0 5.2e-13
Cl1n_d o1n_d 0 5.2e-13
Cin2p_d s2p_d i2p_d 5e-13
Cin2n_d s2n_d i2n_d 5e-13
Cf2p_d o2p_d i2n_d 1e-12
Cf2n_d o2n_d i2p_d 1e-12
Efb2p_d fb2p_d vicm o2p_d vocm 1
Efb2n_d fb2n_d vicm o2n_d vocm 1
Rfb2p_d fb2p_d i2n_d 1e9
Rfb2n_d fb2n_d i2p_d 1e9
Cl2p_d o2p_d 0 7e-14
Cl2n_d o2n_d 0 7e-14
Ck2p_d i2p_d vicm 2.5e-13
Ck2n_d i2n_d vicm 2.5e-13
.control
set wr_singlescale
set wr_vecnames
save v(o1p_a) v(o1n_a) v(o2p_a) v(o2n_a) v(o1p_b) v(o1n_b) v(o2p_b) v(o2n_b) v(o1p_c) v(o1n_c) v(o2p_c) v(o2n_c) v(o1p_d) v(o1n_d) v(o2p_d) v(o2n_d) v(ibtp_a) v(ibn_a) v(ibp_a) v(ivbpc_a) v(ivbnc_a) v(ibtp_b) v(ibn_b) v(ibp_b) v(ivbpc_b) v(ivbnc_b)
tran 0.25n 6.75e-06 0 0.5n
wrdata tran_tt27_b1_tr.csv v(o1p_a) v(o1n_a) v(o2p_a) v(o2n_a) v(o1p_b) v(o1n_b) v(o2p_b) v(o2n_b) v(o1p_c) v(o1n_c) v(o2p_c) v(o2n_c) v(o1p_d) v(o1n_d) v(o2p_d) v(o2n_d) v(ibtp_a) v(ibn_a) v(ibp_a) v(ivbpc_a) v(ivbnc_a) v(ibtp_b) v(ibn_b) v(ibp_b) v(ivbpc_b) v(ivbnc_b)
quit
.endc
.end
