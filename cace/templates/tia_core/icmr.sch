v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 -140 -1460 700 -1460 {}
L 4 700 -1460 700 -1130 {}
L 4 -140 -1130 700 -1130 {}
L 4 -140 -1460 -140 -1130 {}
L 4 -140 -1110 700 -1110 {}
L 4 700 -1110 700 -790 {}
L 4 -140 -790 700 -790 {}
L 4 -140 -1110 -140 -790 {}
L 4 -140 -770 700 -770 {}
L 4 700 -770 700 -450 {}
L 4 -140 -450 700 -450 {}
L 4 -140 -770 -140 -450 {}
L 4 -140 -430 340 -430 {}
L 4 340 -430 340 -130 {}
L 4 -140 -130 340 -130 {}
L 4 -140 -430 -140 -130 {}
L 4 360 -430 700 -430 {}
L 4 700 -430 700 -130 {}
L 4 360 -130 700 -130 {}
L 4 360 -430 360 -130 {}
L 4 720 -1460 1640 -1460 {}
L 4 1640 -1460 1640 -130 {}
L 4 720 -130 1640 -130 {}
L 4 720 -1460 720 -130 {}
T {tia_core: usable common-mode range (100 mV signal within 2 %, output common mode within 20 mV)} -120 -1530 0 0 0.6 0.6 {}
T {SUPPLY, REFERENCE, CMFB} -120 -1445 0 0 0.4 0.4 {}
T {SC-CMFB CLOCKS (all switches open)} -120 -1095 0 0 0.4 0.4 {}
T {FEEDBACK SELECT (3.3 V, one-hot RF, binary CF)} -120 -755 0 0 0.4 0.4 {}
T {LOOP PROBE} -120 -415 0 0 0.4 0.4 {}
T {LOAD} 380 -415 0 0 0.4 0.4 {}
T {SENSOR, FEEDBACK BANKS AND DUT} 740 -1445 0 0 0.4 0.4 {}
N -40 -1310 -40 -1330 {lab=VDD}
N -40 -1250 -40 -1230 {lab=VSS}
N -100 -1310 -100 -1330 {lab=VSS}
N -100 -1250 -100 -1230 {lab=0}
N 95 -1310 95 -1330 {lab=VCM}
N 95 -1250 95 -1230 {lab=VSS}
N 210 -1310 210 -1330 {lab=VDD}
N 210 -1250 210 -1230 {lab=VB4}
N 300 -1310 300 -1330 {lab=CMFB_ID}
N 300 -1250 300 -1230 {lab=VSS}
N -110 -980 -110 -1000 {lab=PHI1}
N -110 -920 -110 -900 {lab=VSS}
N 60 -980 60 -1000 {lab=PHI1_N}
N 60 -920 60 -900 {lab=VSS}
N 230 -980 230 -1000 {lab=PHI2}
N 230 -920 230 -900 {lab=VSS}
N 400 -980 400 -1000 {lab=PHI2_N}
N 400 -920 400 -900 {lab=VSS}
N 60 -640 60 -660 {lab=RS1}
N 60 -580 60 -560 {lab=VSS}
N 165 -640 165 -660 {lab=RS2}
N 165 -580 165 -560 {lab=VSS}
N 270 -640 270 -660 {lab=RS3}
N 270 -580 270 -560 {lab=VSS}
N 375 -640 375 -660 {lab=RS4}
N 375 -580 375 -560 {lab=VSS}
N 500 -640 500 -660 {lab=CS1}
N 500 -580 500 -560 {lab=VSS}
N 605 -640 605 -660 {lab=CS2}
N 605 -580 605 -560 {lab=VSS}
N 100 -310 100 -330 {lab=INN}
N 100 -250 100 -230 {lab=FBN}
N 240 -310 240 -330 {lab=INP}
N 240 -250 240 -230 {lab=FBP}
N 460 -310 460 -330 {lab=OUTP}
N 460 -250 460 -230 {lab=VSS}
N 600 -310 600 -330 {lab=OUTN}
N 600 -250 600 -230 {lab=VSS}
N 1160 -820 1130 -820 {lab=INN}
N 1160 -800 1130 -800 {lab=VCM}
N 1160 -780 1130 -780 {lab=INP}
N 1000 -1050 1190 -1050 {lab=FBN}
N 1380 -1050 1560 -1050 {lab=OUTP}
N 1000 -1280 1190 -1280 {lab=FBN}
N 1380 -1280 1560 -1280 {lab=OUTP}
N 1000 -1280 1000 -1050 {lab=FBN}
N 1000 -1050 1000 -920 {lab=FBN}
N 1000 -920 900 -920 {lab=FBN}
N 900 -920 780 -920 {lab=FBN}
N 1560 -1280 1560 -1050 {lab=OUTP}
N 1560 -1050 1560 -810 {lab=OUTP}
N 1420 -810 1560 -810 {lab=OUTP}
N 1000 -490 1190 -490 {lab=FBP}
N 1380 -490 1560 -490 {lab=OUTN}
N 1000 -260 1190 -260 {lab=FBP}
N 1380 -260 1560 -260 {lab=OUTN}
N 1000 -260 1000 -490 {lab=FBP}
N 1000 -490 1000 -680 {lab=FBP}
N 1000 -680 900 -680 {lab=FBP}
N 900 -680 780 -680 {lab=FBP}
N 1560 -260 1560 -490 {lab=OUTN}
N 1560 -490 1560 -790 {lab=OUTN}
N 1420 -790 1560 -790 {lab=OUTN}
N 780 -920 780 -830 {lab=FBN}
N 780 -770 780 -680 {lab=FBP}
N 900 -920 900 -830 {lab=FBN}
N 900 -770 900 -680 {lab=FBP}
C {lab_pin.sym} -40 -1330 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -40 -1230 3 0 {name=p2 sig_type=std_logic lab=VSS}
C {vsource.sym} -40 -1280 0 0 {name=VDD value="\{vdd\}" savecurrent=false}
C {lab_pin.sym} -100 -1330 1 0 {name=p3 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -100 -1230 3 0 {name=p4 sig_type=std_logic lab=0}
C {vsource.sym} -100 -1280 0 0 {name=VSS value="0" savecurrent=false}
C {lab_pin.sym} 95 -1330 1 0 {name=p5 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 95 -1230 3 0 {name=p6 sig_type=std_logic lab=VSS}
C {vsource.sym} 95 -1280 0 0 {name=VCM value="pwl(0 \{vcm\} 1 \{vcm\})" savecurrent=false}
C {lab_pin.sym} 210 -1330 1 0 {name=p7 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 210 -1230 3 0 {name=p8 sig_type=std_logic lab=VB4}
C {isource.sym} 210 -1280 0 0 {name=IBIAS value="\{ib\}"}
C {lab_pin.sym} 300 -1330 1 0 {name=p9 sig_type=std_logic lab=CMFB_ID}
C {noconn.sym} 300 -1330 1 0 {name=lnk1}
C {lab_pin.sym} 300 -1230 3 0 {name=p10 sig_type=std_logic lab=VSS}
C {bsource.sym} 300 -1280 0 0 {name=BCMFB VAR=V FUNC="'min(max(V(VB4)+(V(OUTP)+V(OUTN))/2-V(VCM),0),V(VDD))'"}
C {lab_pin.sym} -110 -1000 1 0 {name=p11 sig_type=std_logic lab=PHI1}
C {lab_pin.sym} -110 -900 3 0 {name=p12 sig_type=std_logic lab=VSS}
C {vsource.sym} -110 -950 0 0 {name=VPHI1 value="0" savecurrent=false}
C {lab_pin.sym} 60 -1000 1 0 {name=p13 sig_type=std_logic lab=PHI1_N}
C {lab_pin.sym} 60 -900 3 0 {name=p14 sig_type=std_logic lab=VSS}
C {vsource.sym} 60 -950 0 0 {name=VPHI1_N value="\{vdd\}" savecurrent=false}
C {lab_pin.sym} 230 -1000 1 0 {name=p15 sig_type=std_logic lab=PHI2}
C {lab_pin.sym} 230 -900 3 0 {name=p16 sig_type=std_logic lab=VSS}
C {vsource.sym} 230 -950 0 0 {name=VPHI2 value="0" savecurrent=false}
C {lab_pin.sym} 400 -1000 1 0 {name=p17 sig_type=std_logic lab=PHI2_N}
C {lab_pin.sym} 400 -900 3 0 {name=p18 sig_type=std_logic lab=VSS}
C {vsource.sym} 400 -950 0 0 {name=VPHI2_N value="\{vdd\}" savecurrent=false}
C {lab_pin.sym} 60 -660 1 0 {name=p19 sig_type=std_logic lab=RS1}
C {lab_pin.sym} 60 -560 3 0 {name=p20 sig_type=std_logic lab=VSS}
C {vsource.sym} 60 -610 0 0 {name=VRS1 value="\{rs1\}" savecurrent=false}
C {lab_pin.sym} 165 -660 1 0 {name=p21 sig_type=std_logic lab=RS2}
C {lab_pin.sym} 165 -560 3 0 {name=p22 sig_type=std_logic lab=VSS}
C {vsource.sym} 165 -610 0 0 {name=VRS2 value="\{rs2\}" savecurrent=false}
C {lab_pin.sym} 270 -660 1 0 {name=p23 sig_type=std_logic lab=RS3}
C {lab_pin.sym} 270 -560 3 0 {name=p24 sig_type=std_logic lab=VSS}
C {vsource.sym} 270 -610 0 0 {name=VRS3 value="\{rs3\}" savecurrent=false}
C {lab_pin.sym} 375 -660 1 0 {name=p25 sig_type=std_logic lab=RS4}
C {lab_pin.sym} 375 -560 3 0 {name=p26 sig_type=std_logic lab=VSS}
C {vsource.sym} 375 -610 0 0 {name=VRS4 value="\{rs4\}" savecurrent=false}
C {lab_pin.sym} 500 -660 1 0 {name=p27 sig_type=std_logic lab=CS1}
C {lab_pin.sym} 500 -560 3 0 {name=p28 sig_type=std_logic lab=VSS}
C {vsource.sym} 500 -610 0 0 {name=VCS1 value="\{cs1\}" savecurrent=false}
C {lab_pin.sym} 605 -660 1 0 {name=p29 sig_type=std_logic lab=CS2}
C {lab_pin.sym} 605 -560 3 0 {name=p30 sig_type=std_logic lab=VSS}
C {vsource.sym} 605 -610 0 0 {name=VCS2 value="\{cs2\}" savecurrent=false}
C {lab_pin.sym} 100 -330 1 0 {name=p31 sig_type=std_logic lab=INN}
C {lab_pin.sym} 100 -230 3 0 {name=p32 sig_type=std_logic lab=FBN}
C {vsource.sym} 100 -280 0 0 {name=VPN value="dc 0" savecurrent=false}
C {lab_pin.sym} 240 -330 1 0 {name=p33 sig_type=std_logic lab=INP}
C {lab_pin.sym} 240 -230 3 0 {name=p34 sig_type=std_logic lab=FBP}
C {vsource.sym} 240 -280 0 0 {name=VPP value="dc 0" savecurrent=false}
C {lab_pin.sym} 460 -330 1 0 {name=p35 sig_type=std_logic lab=OUTP}
C {lab_pin.sym} 460 -230 3 0 {name=p36 sig_type=std_logic lab=VSS}
C {capa.sym} 460 -280 0 0 {name=CLP value="\{cl\}" m=1}
C {lab_pin.sym} 600 -330 1 0 {name=p37 sig_type=std_logic lab=OUTN}
C {lab_pin.sym} 600 -230 3 0 {name=p38 sig_type=std_logic lab=VSS}
C {capa.sym} 600 -280 0 0 {name=CLN value="\{cl\}" m=1}
C {tia_core.sym} 1290 -800 0 0 {name=x1}
C {lab_pin.sym} 1240 -920 1 0 {name=p39 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1270 -920 1 0 {name=p40 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1340 -920 1 0 {name=p41 sig_type=std_logic lab=VB4}
C {lab_pin.sym} 1340 -680 3 0 {name=p42 sig_type=std_logic lab=PHI1}
C {lab_pin.sym} 1310 -680 3 0 {name=p43 sig_type=std_logic lab=PHI1_N}
C {lab_pin.sym} 1270 -680 3 0 {name=p44 sig_type=std_logic lab=PHI2}
C {lab_pin.sym} 1240 -680 3 0 {name=p45 sig_type=std_logic lab=PHI2_N}
C {lab_pin.sym} 1130 -820 0 0 {name=p46 sig_type=std_logic lab=INN}
C {lab_pin.sym} 1130 -800 0 0 {name=p47 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 1130 -780 0 0 {name=p48 sig_type=std_logic lab=INP}
C {2-bit_rheostat.sym} 1260 -1060 0 0 {name=xRFN}
C {lab_pin.sym} 1220 -1000 3 0 {name=p49 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1220 -1110 1 0 {name=p50 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1240 -1110 1 0 {name=p51 sig_type=std_logic lab=RS1}
C {lab_pin.sym} 1260 -1110 1 0 {name=p52 sig_type=std_logic lab=RS2}
C {lab_pin.sym} 1280 -1110 1 0 {name=p53 sig_type=std_logic lab=RS3}
C {lab_pin.sym} 1300 -1110 1 0 {name=p54 sig_type=std_logic lab=RS4}
C {2-bit_varcap.sym} 1260 -1290 0 0 {name=xCFN}
C {lab_pin.sym} 1220 -1230 3 0 {name=p55 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1220 -1340 1 0 {name=p56 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1240 -1340 1 0 {name=p57 sig_type=std_logic lab=CS1}
C {lab_pin.sym} 1260 -1340 1 0 {name=p58 sig_type=std_logic lab=CS2}
C {lab_pin.sym} 1000 -920 2 0 {name=p59 sig_type=std_logic lab=FBN}
C {lab_pin.sym} 1560 -810 2 0 {name=p60 sig_type=std_logic lab=OUTP}
C {2-bit_rheostat.sym} 1260 -500 0 0 {name=xRFP}
C {lab_pin.sym} 1220 -440 3 0 {name=p61 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1220 -550 1 0 {name=p62 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1240 -550 1 0 {name=p63 sig_type=std_logic lab=RS1}
C {lab_pin.sym} 1260 -550 1 0 {name=p64 sig_type=std_logic lab=RS2}
C {lab_pin.sym} 1280 -550 1 0 {name=p65 sig_type=std_logic lab=RS3}
C {lab_pin.sym} 1300 -550 1 0 {name=p66 sig_type=std_logic lab=RS4}
C {2-bit_varcap.sym} 1260 -270 0 0 {name=xCFP}
C {lab_pin.sym} 1220 -210 3 0 {name=p67 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1220 -320 1 0 {name=p68 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1240 -320 1 0 {name=p69 sig_type=std_logic lab=CS1}
C {lab_pin.sym} 1260 -320 1 0 {name=p70 sig_type=std_logic lab=CS2}
C {lab_pin.sym} 1000 -680 2 0 {name=p71 sig_type=std_logic lab=FBP}
C {lab_pin.sym} 1560 -790 2 0 {name=p72 sig_type=std_logic lab=OUTN}
C {isource.sym} 780 -800 2 0 {name=IIN value="dc \{0.1/(2*rfnom)\}"}
C {capa.sym} 900 -800 0 0 {name=CPD value="\{cpd\}" m=1}
C {code_shown.sym} 1700 -1460 0 0 {name=MODELS only_toplevel=false value=".lib CACE\{PDK_ROOT\}/CACE\{PDK\}/libs.tech/combined/sky130.lib.spice CACE\{corner\}
.include CACE\{DUT_path\}
.include CACE\{root\}/cace/netlist/schematic/feedback_banks.spice
.temp CACE\{temperature\}
.option SEED=CACE[CACE\{seed=12345\} + CACE\{iterations=0\}]
.param vdd=CACE\{vdd\} vcm=\{CACE\{vdd\}/2\} ib=CACE\{ib\} cl=CACE\{cl\} cpd=CACE\{cpd\}
* rfsel 0..3 = 25k 100k 350k 1M. cfsel 0..3 = 5p 15p 25p 35p. cfsel=-1 selects the paired code (3-rfsel)
.param rfsel=CACE\{rfsel\} cfreq=CACE\{cfsel\}
.param cfcode=\{cfreq<0 ? 3-rfsel : cfreq\}
.param rs1=\{rfsel==0 ? vdd : 0\} rs2=\{rfsel==1 ? vdd : 0\} rs3=\{rfsel==2 ? vdd : 0\} rs4=\{rfsel==3 ? vdd : 0\}
.param cs1=\{(cfcode==1)||(cfcode==3) ? vdd : 0\} cs2=\{cfcode>=2 ? vdd : 0\}
.param rfnom=\{rfsel==0 ? 25k : (rfsel==1 ? 100k : (rfsel==2 ? 350k : 1meg))\}
.param cfnom=\{5p+10p*cfcode\} tau=\{rfnom*cfnom\}
* connects the ideal CMFB to the core
VLINK x1.VCMFB CMFB_ID 0
* start values from the simulated power-up at this corner (scripts/characterize.py makes them)
.include CACE\{root\}/cace/netlist/schematic/start/CACE\{corner\}_CACE\{temperature\}_CACE\{vdd\}_CACE\{rfsel\}.nodeset
"}
C {code_shown.sym} 1700 -900 0 0 {name=NGSPICE only_toplevel=false value=".control
set num_threads=CACE\{jobs\}
op
* no result file if the core is not in its normal state
if (abs((v(outp)+v(outn))/2-v(vcm)) gt 0.2) or (abs(i(vdd)) lt 80u) or (abs(i(vdd)) gt 300u)
  echo INVALID OPERATING POINT
  quit
end
let vm=v(vcm)
let vs=v(vdd)
let const.vm0=vm
let const.vd0=v(outp)-v(outn)
alter @vcm[pwl] = [ 0 $&vm 20m $&vs ]
tran 50u 20m
let bad=(abs((v(outp)-v(outn))/const.vd0-1) gt 0.02) or (abs((v(outp)+v(outn))/2-v(vcm)) gt 0.02)
let const.ICMR_MAX=vecmax(v(vcm)*(integ(bad) eq 0))
alter @vcm[pwl] = [ 0 $&const.vm0 20m 0 ]
tran 50u 20m
let bad=(abs((v(outp)-v(outn))/const.vd0-1) gt 0.02) or (abs((v(outp)+v(outn))/2-v(vcm)) gt 0.02)
let const.ICMR_MIN=vecmin(v(vcm)+10*(integ(bad) gt 0))
let MARGIN=min(const.ICMR_MAX-const.vm0,const.vm0-const.ICMR_MIN)
echo $&const.ICMR_MIN $&const.ICMR_MAX $&MARGIN > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.data
.endc
"}
C {title.sym} 160 -30 0 0 {name=l1 author="James Patrick"}
