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
T {Input chopper} 750 -640 0 0 0.25 0.25 {}
T {tia_core_ct_lp: input noise with the choppers (sum over the odd clock harmonics)} -120 -1530 0 0 0.6 0.6 {}
T {SUPPLY, REFERENCE} -120 -1445 0 0 0.4 0.4 {}
T {FEEDBACK SELECT (3.3 V, one-hot RF, binary CF)} -120 -755 0 0 0.4 0.4 {}
T {LOOP PROBE} -120 -415 0 0 0.4 0.4 {}
T {LOAD} 380 -415 0 0 0.4 0.4 {}
T {SENSOR, FEEDBACK BANKS AND DUT} 740 -1445 0 0 0.4 0.4 {}
N 360 -1330 360 -1310 {lab=CHOP}
N 360 -1250 360 -1230 {lab=VSS}
N 1130 -760 1160 -760 {lab=CHOP}
N 790 -535 770 -535 {lab=INN}
N 790 -515 770 -515 {lab=INP}
N 940 -535 960 -535 {lab=GN}
N 940 -515 960 -515 {lab=GP}
N 860 -595 860 -615 {lab=VDD}
N 880 -595 880 -615 {lab=CHOP}
N 860 -445 860 -425 {lab=VSS}
N -40 -1310 -40 -1330 {lab=VDD}
N -40 -1250 -40 -1230 {lab=VSS}
N -100 -1310 -100 -1330 {lab=VSS}
N -100 -1250 -100 -1230 {lab=0}
N 95 -1310 95 -1330 {lab=VCM}
N 95 -1250 95 -1230 {lab=VSS}
N 210 -1310 210 -1330 {lab=VDD}
N 210 -1250 210 -1230 {lab=VB4}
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
N 1160 -820 1130 -820 {lab=GN}
N 1160 -800 1130 -800 {lab=VCM}
N 1160 -780 1130 -780 {lab=GP}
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
C {lab_pin.sym} 360 -1330 1 0 {name=pVCH1 sig_type=std_logic lab=CHOP}
C {lab_pin.sym} 360 -1230 3 0 {name=pVCH2 sig_type=std_logic lab=VSS}
C {vsource.sym} 360 -1280 0 0 {name=VCHOP value="\{vchop\}" savecurrent=false}
C {vsource.sym} 95 -1280 0 0 {name=VCM value="\{vcm\}" savecurrent=false}
C {lab_pin.sym} 210 -1330 1 0 {name=p7 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 210 -1230 3 0 {name=p8 sig_type=std_logic lab=VB4}
C {isource.sym} 210 -1280 0 0 {name=IBIAS value="\{ib\}"}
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
C {vsource.sym} 100 -280 0 0 {name=VPN value="dc 0 ac 0" savecurrent=false}
C {lab_pin.sym} 240 -330 1 0 {name=p33 sig_type=std_logic lab=INP}
C {lab_pin.sym} 240 -230 3 0 {name=p34 sig_type=std_logic lab=FBP}
C {vsource.sym} 240 -280 0 0 {name=VPP value="dc 0" savecurrent=false}
C {lab_pin.sym} 460 -330 1 0 {name=p35 sig_type=std_logic lab=OUTP}
C {lab_pin.sym} 460 -230 3 0 {name=p36 sig_type=std_logic lab=VSS}
C {capa.sym} 460 -280 0 0 {name=CLP value="\{cl\}" m=1}
C {lab_pin.sym} 600 -330 1 0 {name=p37 sig_type=std_logic lab=OUTN}
C {lab_pin.sym} 600 -230 3 0 {name=p38 sig_type=std_logic lab=VSS}
C {capa.sym} 600 -280 0 0 {name=CLN value="\{cl\}" m=1}
C {tia_core_ct_lp.sym} 1290 -800 0 0 {name=x1}
C {lab_pin.sym} 1130 -760 0 0 {name=pCHOP sig_type=std_logic lab=CHOP}
C {chopper.sym} 1000 -415 0 0 {name=xCHI ltg=\{ltg\} linv=\{linv\} wptg=\{wptg\} wntg=\{wntg\} wpinv=\{wpinv\} wninv=\{wninv\}}
C {lab_pin.sym} 770 -535 0 0 {name=pCHI0 sig_type=std_logic lab=INN}
C {lab_pin.sym} 770 -515 0 0 {name=pCHI1 sig_type=std_logic lab=INP}
C {lab_pin.sym} 960 -535 2 0 {name=pCHI2 sig_type=std_logic lab=GN}
C {lab_pin.sym} 960 -515 2 0 {name=pCHI3 sig_type=std_logic lab=GP}
C {lab_pin.sym} 860 -615 0 0 {name=pCHI4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 880 -615 2 0 {name=pCHI5 sig_type=std_logic lab=CHOP}
C {lab_pin.sym} 860 -425 0 0 {name=pCHI6 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1240 -920 1 0 {name=p39 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1270 -920 1 0 {name=p40 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1340 -920 1 0 {name=p41 sig_type=std_logic lab=VB4}
C {lab_pin.sym} 1130 -820 0 0 {name=p46 sig_type=std_logic lab=GN}
C {lab_pin.sym} 1130 -800 0 0 {name=p47 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 1130 -780 0 0 {name=p48 sig_type=std_logic lab=GP}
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
C {isource.sym} 780 -800 2 0 {name=IIN value="dc 0 ac 1"}
C {capa.sym} 900 -800 0 0 {name=CPD value="\{cpd\}" m=1}
C {code_shown.sym} 1700 -1460 0 0 {name=MODELS only_toplevel=false value=".lib CACE\{PDK_ROOT\}/CACE\{PDK\}/libs.tech/combined/sky130.lib.spice CACE\{corner\}
.include CACE\{DUT_path\}
.include CACE\{root\}/cace/netlist/schematic/feedback_banks.spice
.temp CACE\{temperature\}
.option SEED=CACE[CACE\{seed=12345\} + CACE\{iterations=0\}]
* input chopper xCHI sizes in um: transmission gates, then inverter
.param ltg=0.5 wptg=3 wntg=1
.param linv=0.5 wpinv=3 wninv=1
* chopper clock VCHOP: stopped (straight connection)
.param vchop=0
.param vdd=CACE\{vdd\} vcm=\{CACE\{vdd\}/2\} ib=CACE\{ib\} cl=CACE\{cl\} cpd=CACE\{cpd\}
* rfsel 0..3 = 25k 100k 350k 1M. cfsel 0..3 = 5p 15p 25p 35p. cfsel=-1 selects the paired code (3-rfsel)
.param rfsel=CACE\{rfsel\} cfreq=CACE\{cfsel\}
.param cfcode=\{cfreq<0 ? 3-rfsel : cfreq\}
.param rs1=\{rfsel==0 ? vdd : 0\} rs2=\{rfsel==1 ? vdd : 0\} rs3=\{rfsel==2 ? vdd : 0\} rs4=\{rfsel==3 ? vdd : 0\}
.param cs1=\{(cfcode==1)||(cfcode==3) ? vdd : 0\} cs2=\{cfcode>=2 ? vdd : 0\}
.param rfnom=\{rfsel==0 ? 25k : (rfsel==1 ? 100k : (rfsel==2 ? 350k : 1meg))\}
.param cfnom=\{5p+10p*cfcode\} tau=\{rfnom*cfnom\}
* start values from the simulated power-up at this corner (scripts/characterize.py makes them)
.include CACE\{root\}/cace/netlist/schematic/start/CACE\{corner\}_CACE\{temperature\}_CACE\{vdd\}_CACE\{rfsel\}.nodeset
"}
C {code_shown.sym} 1700 -900 0 0 {name=NGSPICE only_toplevel=false value=".control
set num_threads=CACE\{jobs\}
* the PDK resistors have noise only if this variable is set before ngspice reads the netlist
if $?enable_noisy_r = 0
  set enable_noisy_r
  source CACE\{simpath\}/CACE\{filename\}.spice
  quit
end
* the default solver (KLU) finds a state that is not physical when the resistors have noise
option sparse
op
* no result file if the core is not in its normal state
if (abs((v(outp)+v(outn))/2-v(vcm)) gt 0.2) or (abs(i(vdd)) lt 10u) or (abs(i(vdd)) gt 100u)
  echo INVALID OPERATING POINT
  quit
end
* noise of each device around the odd harmonics of the 25 kHz chopper clock.
* scripts/chopped_noise.py moves the noise of the chopped devices to the baseband and writes the result file
set width=300
ac lin 1 10 10
let rt=mag(v(outp)-v(outn))
echo $&rt > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.rt
noise v(outp,outn) vpn dec 50 0.5 20 1
print all > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.n0
noise v(outp,outn) vpn lin 5 24980 25020 1
print all > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.n1
noise v(outp,outn) vpn lin 5 74980 75020 1
print all > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.n3
noise v(outp,outn) vpn lin 5 124980 125020 1
print all > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.n5
noise v(outp,outn) vpn lin 5 174980 175020 1
print all > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.n7
noise v(outp,outn) vpn lin 5 224980 225020 1
print all > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.n9
noise v(outp,outn) vpn lin 5 274980 275020 1
print all > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.n11
shell python3 CACE\{root\}/scripts/chopped_noise.py CACE\{simpath\}/CACE\{filename\}_CACE\{N\}
.endc
"}
C {title.sym} 160 -30 0 0 {name=l1 author="James Patrick"}
