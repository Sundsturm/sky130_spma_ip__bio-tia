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
L 4 -140 -770 360 -770 {}
L 4 360 -770 360 -450 {}
L 4 -140 -450 360 -450 {}
L 4 -140 -770 -140 -450 {}
L 4 380 -770 700 -770 {}
L 4 700 -770 700 -450 {}
L 4 380 -450 700 -450 {}
L 4 380 -770 380 -450 {}
L 4 720 -1460 1860 -1460 {}
L 4 1860 -1460 1860 -110 {}
L 4 720 -110 1860 -110 {}
L 4 720 -1460 720 -110 {}
B 2 1920 -1395 3120 -1030 {flags=graph,unlocked
y1=19.8
y2=21.2
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=2.5
divx=10
subdivx=4
node="light_uw"
color="4"
dataset=-1
unitx=1
logx=0
logy=0
sim_type=tran
autoload=0
linewidth_mult=1.5}
B 2 1920 -955 3120 -590 {flags=graph,unlocked
y1=-1
y2=1
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=2.5
divx=10
subdivx=4
node="\\"Current uA; i_signal_ua\\"
\\"Voltage V; v_out_v\\""
color="4 5"
dataset=-1
unitx=1
logx=0
logy=0
sim_type=tran
autoload=0
linewidth_mult=1.5}
B 2 1920 -515 3120 -150 {flags=graph,unlocked
y1=1
y2=2.3
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=2.5
divx=10
subdivx=4
node="outp
outn
vocm"
color="4 5 8"
dataset=-1
unitx=1
logx=0
logy=0
sim_type=tran
autoload=0
linewidth_mult=1.5}
T {tia_core: light to voltage, PPG heartbeat, RF = 1 Mohm, CF = 5 pF} -120 -1530 0 0 0.6 0.6 {}
T {SUPPLY, REFERENCE, CMFB} -120 -1445 0 0 0.4 0.4 {}
T {SC-CMFB CLOCKS (all switches open, ideal CMFB)} -120 -1095 0 0 0.4 0.4 {}
T {LIGHT POWER (1 V = 1 uW)} -120 -755 0 0 0.4 0.4 {}
T {LOAD} 400 -755 0 0 0.4 0.4 {}
T {BPW34 PHOTODIODE, IDEAL DC CANCEL (IDAC IS TBA), FEEDBACK BANKS, DUT} 740 -1445 0 0 0.4 0.4 {}
T {Light power [uW]} 1920 -1440 0 0 0.4 0.4 {}
T {Photocurrent after DC cancel [uA] and output voltage OUTN - OUTP [V]} 1920 -1000 0 0 0.4 0.4 {}
T {Outputs and output common mode [V]} 1920 -560 0 0 0.4 0.4 {}
N -100 -1310 -100 -1330 {lab=VSS}
N -100 -1250 -100 -1230 {lab=0}
N -40 -1310 -40 -1330 {lab=VDD}
N -40 -1250 -40 -1230 {lab=VSS}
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
N -80 -640 -80 -660 {lab=PH}
N -80 -580 -80 -560 {lab=VSS}
N 130 -640 130 -660 {lab=POPT}
N 130 -580 130 -560 {lab=VSS}
N 440 -640 440 -660 {lab=OUTP}
N 440 -580 440 -560 {lab=VSS}
N 570 -640 570 -660 {lab=OUTN}
N 570 -580 570 -560 {lab=VSS}
N 1380 -805 1350 -805 {lab=INN}
N 1380 -785 1350 -785 {lab=VCM}
N 1380 -765 1350 -765 {lab=INP}
N 1220 -1055 1410 -1055 {lab=INN}
N 1600 -1055 1780 -1055 {lab=OUTP}
N 1220 -1265 1410 -1265 {lab=INN}
N 1600 -1265 1780 -1265 {lab=OUTP}
N 1220 -1265 1220 -1055 {lab=INN}
N 1220 -1055 1220 -905 {lab=INN}
N 1780 -1265 1780 -1055 {lab=OUTP}
N 1780 -1055 1780 -795 {lab=OUTP}
N 1640 -795 1780 -795 {lab=OUTP}
N 910 -905 770 -905 {lab=AN}
N 950 -905 910 -905 {lab=AN}
N 1060 -905 1010 -905 {lab=INN}
N 1140 -905 1060 -905 {lab=INN}
N 1220 -905 1140 -905 {lab=INN}
N 770 -905 770 -815 {lab=AN}
N 910 -905 910 -815 {lab=AN}
N 1060 -905 1060 -815 {lab=INN}
N 1140 -905 1140 -815 {lab=INN}
N 1220 -465 1410 -465 {lab=INP}
N 1600 -465 1780 -465 {lab=OUTN}
N 1220 -260 1410 -260 {lab=INP}
N 1600 -260 1780 -260 {lab=OUTN}
N 1220 -260 1220 -465 {lab=INP}
N 1220 -465 1220 -665 {lab=INP}
N 1780 -260 1780 -465 {lab=OUTN}
N 1780 -465 1780 -775 {lab=OUTN}
N 1640 -775 1780 -775 {lab=OUTN}
N 910 -665 770 -665 {lab=INP}
N 1060 -665 910 -665 {lab=INP}
N 1140 -665 1060 -665 {lab=INP}
N 1220 -665 1140 -665 {lab=INP}
N 770 -665 770 -755 {lab=INP}
N 910 -665 910 -755 {lab=INP}
N 1060 -665 1060 -755 {lab=INP}
N 1140 -665 1140 -755 {lab=INP}
C {lab_pin.sym} -100 -1330 1 0 {name=p1 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -100 -1230 3 0 {name=p2 sig_type=std_logic lab=0}
C {vsource.sym} -100 -1280 0 0 {name=VSS value="0" savecurrent=false}
C {lab_pin.sym} -40 -1330 1 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -40 -1230 3 0 {name=p4 sig_type=std_logic lab=VSS}
C {vsource.sym} -40 -1280 0 0 {name=VDD value="\{vdd\}" savecurrent=false}
C {lab_pin.sym} 95 -1330 1 0 {name=p5 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 95 -1230 3 0 {name=p6 sig_type=std_logic lab=VSS}
C {vsource.sym} 95 -1280 0 0 {name=VCM value="\{vcm\}" savecurrent=false}
C {lab_pin.sym} 210 -1330 1 0 {name=p7 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 210 -1230 3 0 {name=p8 sig_type=std_logic lab=VB4}
C {isource.sym} 210 -1280 0 0 {name=IBIAS value="1u"}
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
C {lab_pin.sym} -80 -660 1 0 {name=p19 sig_type=std_logic lab=PH}
C {lab_pin.sym} -80 -560 3 0 {name=p20 sig_type=std_logic lab=VSS}
C {bsource.sym} -80 -610 0 0 {name=BPH VAR=V FUNC="'TIME-tb*floor(TIME/tb)'"}
C {lab_pin.sym} 130 -660 1 0 {name=p21 sig_type=std_logic lab=POPT}
C {lab_pin.sym} 130 -560 3 0 {name=p22 sig_type=std_logic lab=VSS}
C {bsource.sym} 130 -610 0 0 {name=BOPT VAR=V FUNC="'pdc+pac*V(SHAPE)'"}
C {lab_pin.sym} 440 -660 1 0 {name=p23 sig_type=std_logic lab=OUTP}
C {lab_pin.sym} 440 -560 3 0 {name=p24 sig_type=std_logic lab=VSS}
C {capa.sym} 440 -610 0 0 {name=CLP value="\{cl\}" m=1}
C {lab_pin.sym} 570 -660 1 0 {name=p25 sig_type=std_logic lab=OUTN}
C {lab_pin.sym} 570 -560 3 0 {name=p26 sig_type=std_logic lab=VSS}
C {capa.sym} 570 -610 0 0 {name=CLN value="\{cl\}" m=1}
C {tia_core.sym} 1510 -785 0 0 {name=x1}
C {lab_pin.sym} 1460 -905 1 0 {name=p27 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1490 -905 1 0 {name=p28 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1560 -905 1 0 {name=p29 sig_type=std_logic lab=VB4}
C {lab_pin.sym} 1560 -665 3 0 {name=p30 sig_type=std_logic lab=PHI1}
C {lab_pin.sym} 1530 -665 3 0 {name=p31 sig_type=std_logic lab=PHI1_N}
C {lab_pin.sym} 1490 -665 3 0 {name=p32 sig_type=std_logic lab=PHI2}
C {lab_pin.sym} 1460 -665 3 0 {name=p33 sig_type=std_logic lab=PHI2_N}
C {lab_pin.sym} 1350 -805 0 0 {name=p34 sig_type=std_logic lab=INN}
C {lab_pin.sym} 1350 -785 0 0 {name=p35 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 1350 -765 0 0 {name=p36 sig_type=std_logic lab=INP}
C {2-bit_rheostat.sym} 1480 -1065 0 0 {name=xRFN}
C {lab_pin.sym} 1440 -1005 3 0 {name=p37 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1440 -1115 1 0 {name=p38 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1460 -1115 1 0 {name=p39 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1480 -1115 1 0 {name=p40 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1500 -1115 1 0 {name=p41 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1520 -1115 1 0 {name=p42 sig_type=std_logic lab=VDD}
C {2-bit_varcap.sym} 1480 -1275 0 0 {name=xCFN}
C {lab_pin.sym} 1440 -1215 3 0 {name=p43 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1440 -1325 1 0 {name=p44 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1460 -1325 1 0 {name=p45 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1480 -1325 1 0 {name=p46 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1220 -905 2 0 {name=p47 sig_type=std_logic lab=INN}
C {lab_pin.sym} 1780 -795 2 0 {name=p48 sig_type=std_logic lab=OUTP}
C {lab_pin.sym} 770 -905 0 0 {name=p49 sig_type=std_logic lab=AN}
C {vsource.sym} 980 -905 3 0 {name=VIS value="dc 0" savecurrent=false}
C {2-bit_rheostat.sym} 1480 -475 0 0 {name=xRFP}
C {lab_pin.sym} 1440 -415 3 0 {name=p50 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1440 -525 1 0 {name=p51 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1460 -525 1 0 {name=p52 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1480 -525 1 0 {name=p53 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1500 -525 1 0 {name=p54 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1520 -525 1 0 {name=p55 sig_type=std_logic lab=VDD}
C {2-bit_varcap.sym} 1480 -270 0 0 {name=xCFP}
C {lab_pin.sym} 1440 -210 3 0 {name=p56 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1440 -320 1 0 {name=p57 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1460 -320 1 0 {name=p58 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1480 -320 1 0 {name=p59 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1220 -665 2 0 {name=p60 sig_type=std_logic lab=INP}
C {lab_pin.sym} 1780 -775 2 0 {name=p61 sig_type=std_logic lab=OUTN}
C {bsource.sym} 770 -785 2 1 {name=BPD VAR=I FUNC="'resp*V(POPT)+idark'"}
C {res.sym} 1060 -785 0 0 {name=RSH value=1G footprint=1206 device=resistor m=1}
C {capa.sym} 1140 -785 0 0 {name=CPD value=72p m=1}
C {isource.sym} 910 -785 0 0 {name=IDC value="\{idc\}"}
C {sky130_fd_pr/corner.sym} -120 -410 0 0 {name=CORNER only_toplevel=true corner=tt}
C {code_shown.sym} 60 -410 0 0 {name=PARAMS only_toplevel=false value=".param vdd=3.3 vcm=\{vdd/2\} cl=30p
* BPW34 photodiode. Light power is in uW
.param resp=0.62u idark=2n
* 1 Tohm to ground: DC path for the open bank branches
.option rshunt=1e12
* 72 beats/min, 20 uW constant, 1 uW pulse
.param pdc=20 pac=1 tb=\{60/72\}
BSHAPE SHAPE 0 V='exp(-((V(PH)-0.22)/0.075)*((V(PH)-0.22)/0.075))
+ +0.38*exp(-((V(PH)-0.47)/0.1)*((V(PH)-0.47)/0.1))'
* ideal cancel current for the constant light
.param idc=\{resp*(pdc+pac/2)+idark\}
* connects the ideal CMFB to the core
VLINK x1.VCMFB CMFB_ID 0
* start guesses for the DC solver
.nodeset v(OUTP)=\{vcm\} v(OUTN)=\{vcm\}
.nodeset v(INN)=\{vcm\} v(INP)=\{vcm\} v(VB4)=1.42
.nodeset v(x1.A1)=\{vdd-1.15\} v(x1.A2)=\{vdd-1.15\}
.nodeset v(x1.B1)=1 v(x1.B2)=1 v(x1.VCMFB)=1.42
.nodeset v(x1.VB1)=\{vdd-1.6\} v(x1.VB2)=\{vdd-1.9\}
.nodeset v(x1.VB3)=1.77 v(x1.VB5)=\{vdd-2.24\}
"}
C {code_shown.sym} 720 -70 0 0 {name=NGSPICE only_toplevel=false value=".control
set num_threads=2
option klu
shell rm -f tb_tia_core_ppg.raw tb_tia_core_ppg.txt
save outp outn vcm popt vis#branch vdd#branch
op
if (abs((v(outp)+v(outn))/2-v(vcm)) gt 0.2) or (abs(i(vdd)) lt 80u)
  echo INVALID OPERATING POINT
  quit
end
tran 1m 2.5
* more light gives a lower OUTP, thus the output is OUTN-OUTP
let light_uW=v(popt)
let i_signal_uA=1e6*i(vis)
let v_out_V=v(outn)-v(outp)
let vocm=(v(outp)+v(outn))/2
write tb_tia_core_ppg.raw light_uW i_signal_uA v_out_V vocm v(outp) v(outn) v(vcm)
let i_pp_uA=vecmax(i_signal_uA)-vecmin(i_signal_uA)
let v_pp_V=vecmax(v_out_V)-vecmin(v_out_V)
let gain_Mohm=v_pp_V/i_pp_uA
let cm_err_mV=1000*(mean(vocm)-v(vcm)[0])
let out_min_V=min(vecmin(v(outp)),vecmin(v(outn)))
let out_max_V=max(vecmax(v(outp)),vecmax(v(outn)))
echo i_pp_uA $&i_pp_uA > tb_tia_core_ppg.txt
echo v_pp_V $&v_pp_V >> tb_tia_core_ppg.txt
echo gain_Mohm $&gain_Mohm >> tb_tia_core_ppg.txt
echo cm_err_mV $&cm_err_mV >> tb_tia_core_ppg.txt
echo out_min_V $&out_min_V >> tb_tia_core_ppg.txt
echo out_max_V $&out_max_V >> tb_tia_core_ppg.txt
let t_ms=1000*time
set hcopydevtype=svg
set color0=white
set color1=black
hardcopy ppg_1_light.svg light_uW vs time title \\"Light power on the photodiode\\" xlabel s ylabel uW
hardcopy ppg_2_current_voltage.svg i_signal_uA v_out_V vs time ylimit -1 1 title \\"Photocurrent after DC cancel [uA] and output voltage [V]\\" xlabel s ylabel \\"uA, V\\"
hardcopy ppg_3_outputs.svg v(outp) v(outn) vocm vs time title \\"Outputs and output common mode\\" xlabel s ylabel V
echo FINISHED: use launcher 2 in xschem
.endc
"}
C {devices/launcher.sym} 2010 -1500 0 0 {name=h62 descr="1. Netlist and simulate" tclcommand="set netlist_dir [file dirname [xschem get schname]]/simulations; file mkdir $netlist_dir; file copy -force $env(PDK_ROOT)/$env(PDK)/libs.tech/ngspice/spinit $netlist_dir/.spiceinit; xschem save; xschem netlist; xschem simulate"}
C {devices/launcher.sym} 2360 -1500 0 0 {name=h63 descr="2. Load waveforms" tclcommand="set f $netlist_dir/tb_tia_core_ppg; if \{![file exists $f.raw] || ![file exists $f.spice] || [file mtime $f.raw] < [file mtime $f.spice]\} \{alert_ \{No new result. Run launcher 1 and wait for FINISHED in the ngspice window.\}\} else \{xschem raw_read $f.raw tran; xschem redraw\}"}
C {title.sym} 20 1000 0 0 {name=l1 author="James Patrick"}
