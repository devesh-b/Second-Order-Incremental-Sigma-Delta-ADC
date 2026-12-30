* c2_bench opac_ff125_b1_nc_short
.lib $PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice ff
.temp 125
.option gmin=1e-15 reltol=1e-6 abstol=1e-14 vntol=1e-9 method=gear
Vicm vicm 0 1.2
Vocm vocm 0 1.5
Vhv hv 0 3.6
Vlv lv 0 1.8
Vph1 ph1 0 0
Vph1b ph1b 0 3.6
Vph2 ph2 0 0
Vph2b ph2b 0 3.6
* OTA1 (cmfb=dc, mut=None)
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
Xmin1 da gp tail tail sky130_fd_pr__pfet_01v8 w=10 l=0.5 m=12 ad=2.9 as=2.9 pd=20.58 ps=20.58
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
Ccp outp ctl 1e-13
Ccn outn ctl 1e-13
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
Bscc vss ctl I = (0.5*(V(outp)+V(outn)) - V(ctl) - V(vocm) + V(bli))/2.5e+06
Bscb bli vss I = (0.5*(V(outp)+V(outn)) - V(ctl) - V(vocm) + V(bli))/2.5e+06
.ends ota1

* OTA2 (cmfb=dc, mut=nc_short, chop=False, vt=no)
.subckt ota2 vdd vss inp inn outp outn vicm vocm ibtp ibn ibp ivbnc ivbpc ivbl0 chp chn chlp chln isl ph1 ph1b ph2 ph2b rstb vocm_rst
XSisl1 inp isl vicm vss sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
XSisl2 inn isl vicm vss sky130_fd_pr__nfet_g5v0d10v5 w=2 l=0.5 m=1 ad=0.58 as=0.58 pd=4.58 ps=4.58
Xmt tail ibtp vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w=3.75 l=6 m=18 ad=1.087 as=1.087 pd=8.08 ps=8.08
Xmin1 da gp tail tail sky130_fd_pr__pfet_01v8 w=10 l=0.5 m=7 ad=2.9 as=2.9 pd=20.58 ps=20.58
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
Rmut1 outn xa 1
Rmut2 outp xb 1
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
Bscc vss ctl I = (0.5*(V(outp)+V(outn)) - V(ctl) - V(vocm) + V(bli))/2.5e+06
Bscb bli vss I = (0.5*(V(outp)+V(outn)) - V(ctl) - V(vocm) + V(bli))/2.5e+06
Vwi1 inp gp 0
Vwi2 inn gm 0
Vwf1 fa xa 0
Vwf2 fb xb 0
.ends ota2

Vdd1_s vdd1_s 0 3.6
Vdd2_ac vdd2_ac 0 3.6
Vdd2_sw vdd2_sw 0 3.6
Vocm2 vocm2 0 1.5
Iibtp_s ibtp_s 0 4.71287e-06
Iibn_s 0 ibn_s 6.24375e-06
Iibp_s ibp_s 0 2.94844e-06
Iivbnc_s 0 ivbnc_s 0
Iivbpc_s ivbpc_s 0 0
Iivbl0_s ivbl0_s 0 9.82813e-07
Xo1_s vdd1_s 0 i1p_s i1n_s o1p_s o1n_s vicm vocm ibtp_s ibn_s ibp_s ivbnc_s ivbpc_s ivbl0_s hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm ota1
Cin1p_s vicm i1p_s 5e-13
Cin1n_s vicm i1n_s 5e-13
Cf1p_s o1p_s i1n_s 4e-12
Cf1n_s o1n_s i1p_s 4e-12
Efb1p_s fb1p_s vicm o1p_s vocm 1
Efb1n_s fb1n_s vicm o1n_s vocm 1
Rfb1p_s fb1p_s i1n_s 1e9
Rfb1n_s fb1n_s i1p_s 1e9
Cl1p_s o1p_s 0 5.2e-13
Cl1n_s o1n_s 0 5.2e-13
Xo2_ac vdd2_ac 0 i2p_ac i2n_ac o2p_ac o2n_ac vicm vocm2 ibtp_s ibn_s ibp_s ivbnc_s ivbpc_s ivbl0_s hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm2 ota2
Clp_ac o2p_ac 0 6e-13
Cln_ac o2n_ac 0 6e-13
Xo2_sw vdd2_sw 0 i2p_sw i2n_sw o2p_sw o2n_sw vicm vocm2 ibtp_s ibn_s ibp_s ivbnc_s ivbpc_s ivbl0_s hv 0 lv 0 0 ph1 ph1b ph2 ph2b hv vocm2 ota2
Clp_sw o2p_sw 0 6e-13
Cln_sw o2n_sw 0 6e-13
Efbp_ac fbp_ac vicm o2p_ac vocm2 1
Efbn_ac fbn_ac vicm o2n_ac vocm2 1
Rfbp_ac fbp_ac i2n_ac 1e9
Rfbn_ac fbn_ac i2p_ac 1e9
Vacp acp vicm dc 0 ac 0.5
Vacn acn vicm dc 0 ac -0.5
Cacp i2p_ac acp 1
Cacn i2n_ac acn 1
Vvid vid 0 0
Esp i2p_sw vicm vid 0 0.5
Esn i2n_sw vicm vid 0 -0.5
.control
set wr_singlescale
set wr_vecnames
op
print i(vdd1_s) i(vdd2_ac)
print v(o2p_ac) v(o2n_ac) v(o2p_sw) v(o2n_sw)
print @m.xo2_ac.xmin1.msky130_fd_pr__pfet_01v8[vds]
print @m.xo2_ac.xmin1.msky130_fd_pr__pfet_01v8[vdsat]
print @m.xo2_ac.xmin1.msky130_fd_pr__pfet_01v8[id]
print @m.xo2_ac.xmpp1.msky130_fd_pr__pfet_g5v0d10v5[vds]
print @m.xo2_ac.xmpp1.msky130_fd_pr__pfet_g5v0d10v5[vdsat]
print @m.xo2_ac.xmpp1.msky130_fd_pr__pfet_g5v0d10v5[id]
print @m.xo2_ac.xmt.msky130_fd_pr__pfet_g5v0d10v5[vds]
print @m.xo2_ac.xmt.msky130_fd_pr__pfet_g5v0d10v5[vdsat]
print @m.xo2_ac.xmt.msky130_fd_pr__pfet_g5v0d10v5[id]
print @m.xo2_ac.xmn1.msky130_fd_pr__nfet_g5v0d10v5[vds]
print @m.xo2_ac.xmn1.msky130_fd_pr__nfet_g5v0d10v5[vdsat]
print @m.xo2_ac.xmn1.msky130_fd_pr__nfet_g5v0d10v5[id]
print @m.xo2_ac.xmnc1.msky130_fd_pr__nfet_g5v0d10v5[vds]
print @m.xo2_ac.xmnc1.msky130_fd_pr__nfet_g5v0d10v5[vdsat]
print @m.xo2_ac.xmnc1.msky130_fd_pr__nfet_g5v0d10v5[id]
print @m.xo2_ac.xmpc1.msky130_fd_pr__pfet_g5v0d10v5[vds]
print @m.xo2_ac.xmpc1.msky130_fd_pr__pfet_g5v0d10v5[vdsat]
print @m.xo2_ac.xmpc1.msky130_fd_pr__pfet_g5v0d10v5[id]
print @m.xo2_ac.xmpl1.msky130_fd_pr__pfet_g5v0d10v5[vds]
print @m.xo2_ac.xmpl1.msky130_fd_pr__pfet_g5v0d10v5[vdsat]
print @m.xo2_ac.xmpl1.msky130_fd_pr__pfet_g5v0d10v5[id]
print @m.xo2_ac.xmplc1.msky130_fd_pr__pfet_g5v0d10v5[vds]
print @m.xo2_ac.xmplc1.msky130_fd_pr__pfet_g5v0d10v5[vdsat]
print @m.xo2_ac.xmplc1.msky130_fd_pr__pfet_g5v0d10v5[id]
ac dec 40 1 1e10
wrdata opac_ff125_b1_nc_short_ac.csv v(o2p_ac,o2n_ac)
dc Vvid -1e-3 1e-3 1e-6
wrdata opac_ff125_b1_nc_short_dc.csv v(o2p_sw,o2n_sw)
quit
.endc
.end
