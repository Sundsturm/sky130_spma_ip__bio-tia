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
y1=0
y2=15
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0.0015
x2=0.0024
divx=9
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
y2=7
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0.0015
x2=0.0024
divx=9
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
y1=0
y2=3.5
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0
x2=0.0024
divx=8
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
T {tia_core: light to voltage, LED pulses with the clocked SC-CMFB, RF = 100 kohm, CF = 25 pF} -120 -1530 0 0 0.6 0.6 {}
T {SUPPLY, REFERENCE, CMFB} -120 -1445 0 0 0.4 0.4 {}
T {SC-CMFB CLOCKS} -120 -1095 0 0 0.4 0.4 {}
T {LIGHT POWER (1 V = 1 uW)} -120 -755 0 0 0.4 0.4 {}
T {LOAD} 400 -755 0 0 0.4 0.4 {}
T {BPW34 PHOTODIODE, IDEAL DC CANCEL (IDAC IS TBA), FEEDBACK BANKS, DUT} 740 -1445 0 0 0.4 0.4 {}
T {Light power [uW]} 1920 -1440 0 0 0.4 0.4 {}
T {Photocurrent after DC cancel [uA] and output voltage OUTN - OUTP [V]} 1920 -1000 0 0 0.4 0.4 {}
T {Power-up and outputs [V]} 1920 -560 0 0 0.4 0.4 {}
N -100 -1310 -100 -1330 {lab=VSS}
N -100 -1250 -100 -1230 {lab=0}
N -40 -1310 -40 -1330 {lab=VDD}
N -40 -1250 -40 -1230 {lab=VSS}
N 95 -1310 95 -1330 {lab=VCM}
N 95 -1250 95 -1230 {lab=VSS}
N 210 -1310 210 -1330 {lab=VDD}
N 210 -1250 210 -1230 {lab=VB4}
N -110 -980 -110 -1000 {lab=PHI1}
N -110 -920 -110 -900 {lab=VSS}
N 94 -980 94 -1000 {lab=PHI1_N}
N 94 -920 94 -900 {lab=VSS}
N 298 -980 298 -1000 {lab=PHI2}
N 298 -920 298 -900 {lab=VSS}
N 502 -980 502 -1000 {lab=PHI2_N}
N 502 -920 502 -900 {lab=VSS}
N -60 -640 -60 -660 {lab=POPT}
N -60 -580 -60 -560 {lab=VSS}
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
C {vsource.sym} -40 -1280 0 0 {name=VDD value="pwl(0 0 100u \{vdd\})" savecurrent=false}
C {lab_pin.sym} 95 -1330 1 0 {name=p5 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 95 -1230 3 0 {name=p6 sig_type=std_logic lab=VSS}
C {vsource.sym} 95 -1280 0 0 {name=VCM value="pwl(0 0 100u \{vcm\})" savecurrent=false}
C {lab_pin.sym} 210 -1330 1 0 {name=p7 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 210 -1230 3 0 {name=p8 sig_type=std_logic lab=VB4}
C {isource.sym} 210 -1280 0 0 {name=IBIAS value="1u"}
C {lab_pin.sym} -110 -1000 1 0 {name=p9 sig_type=std_logic lab=PHI1}
C {lab_pin.sym} -110 -900 3 0 {name=p10 sig_type=std_logic lab=VSS}
C {vsource.sym} -110 -950 0 0 {name=VPHI1 value="pulse(0 \{vdd\} \{ts\} 1n 1n \{tn\} \{tk\})" savecurrent=false}
C {lab_pin.sym} 94 -1000 1 0 {name=p11 sig_type=std_logic lab=PHI1_N}
C {lab_pin.sym} 94 -900 3 0 {name=p12 sig_type=std_logic lab=VSS}
C {vsource.sym} 94 -950 0 0 {name=VPHI1_N value="pulse(\{vdd\} 0 \{ts\} 1n 1n \{tn\} \{tk\})" savecurrent=false}
C {lab_pin.sym} 298 -1000 1 0 {name=p13 sig_type=std_logic lab=PHI2}
C {lab_pin.sym} 298 -900 3 0 {name=p14 sig_type=std_logic lab=VSS}
C {vsource.sym} 298 -950 0 0 {name=VPHI2 value="pulse(0 \{vdd\} \{ts+td\} 1n 1n \{tn\} \{tk\})" savecurrent=false}
C {lab_pin.sym} 502 -1000 1 0 {name=p15 sig_type=std_logic lab=PHI2_N}
C {lab_pin.sym} 502 -900 3 0 {name=p16 sig_type=std_logic lab=VSS}
C {vsource.sym} 502 -950 0 0 {name=VPHI2_N value="pulse(\{vdd\} 0 \{ts+td\} 1n 1n \{tn\} \{tk\})" savecurrent=false}
C {lab_pin.sym} -60 -660 1 0 {name=p17 sig_type=std_logic lab=POPT}
C {lab_pin.sym} -60 -560 3 0 {name=p18 sig_type=std_logic lab=VSS}
C {vsource.sym} -60 -610 0 0 {name=VOPT value="pulse(\{pdc\} \{pdc+pac\} \{t0\} 1u 1u \{tw\} \{tp\})" savecurrent=false}
C {lab_pin.sym} 440 -660 1 0 {name=p19 sig_type=std_logic lab=OUTP}
C {lab_pin.sym} 440 -560 3 0 {name=p20 sig_type=std_logic lab=VSS}
C {capa.sym} 440 -610 0 0 {name=CLP value="\{cl\}" m=1}
C {lab_pin.sym} 570 -660 1 0 {name=p21 sig_type=std_logic lab=OUTN}
C {lab_pin.sym} 570 -560 3 0 {name=p22 sig_type=std_logic lab=VSS}
C {capa.sym} 570 -610 0 0 {name=CLN value="\{cl\}" m=1}
C {tia_core.sym} 1510 -785 0 0 {name=x1}
C {lab_pin.sym} 1460 -905 1 0 {name=p23 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1490 -905 1 0 {name=p24 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1560 -905 1 0 {name=p25 sig_type=std_logic lab=VB4}
C {lab_pin.sym} 1560 -665 3 0 {name=p26 sig_type=std_logic lab=PHI1}
C {lab_pin.sym} 1530 -665 3 0 {name=p27 sig_type=std_logic lab=PHI1_N}
C {lab_pin.sym} 1490 -665 3 0 {name=p28 sig_type=std_logic lab=PHI2}
C {lab_pin.sym} 1460 -665 3 0 {name=p29 sig_type=std_logic lab=PHI2_N}
C {lab_pin.sym} 1350 -805 0 0 {name=p30 sig_type=std_logic lab=INN}
C {lab_pin.sym} 1350 -785 0 0 {name=p31 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 1350 -765 0 0 {name=p32 sig_type=std_logic lab=INP}
C {2-bit_rheostat.sym} 1480 -1065 0 0 {name=xRFN}
C {lab_pin.sym} 1440 -1005 3 0 {name=p33 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1440 -1115 1 0 {name=p34 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1460 -1115 1 0 {name=p35 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1480 -1115 1 0 {name=p36 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1500 -1115 1 0 {name=p37 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1520 -1115 1 0 {name=p38 sig_type=std_logic lab=VSS}
C {2-bit_varcap.sym} 1480 -1275 0 0 {name=xCFN}
C {lab_pin.sym} 1440 -1215 3 0 {name=p39 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1440 -1325 1 0 {name=p40 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1460 -1325 1 0 {name=p41 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1480 -1325 1 0 {name=p42 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1220 -905 2 0 {name=p43 sig_type=std_logic lab=INN}
C {lab_pin.sym} 1780 -795 2 0 {name=p44 sig_type=std_logic lab=OUTP}
C {lab_pin.sym} 770 -905 0 0 {name=p45 sig_type=std_logic lab=AN}
C {vsource.sym} 980 -905 3 0 {name=VIS value="dc 0" savecurrent=false}
C {2-bit_rheostat.sym} 1480 -475 0 0 {name=xRFP}
C {lab_pin.sym} 1440 -415 3 0 {name=p46 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1440 -525 1 0 {name=p47 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1460 -525 1 0 {name=p48 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1480 -525 1 0 {name=p49 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1500 -525 1 0 {name=p50 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1520 -525 1 0 {name=p51 sig_type=std_logic lab=VSS}
C {2-bit_varcap.sym} 1480 -270 0 0 {name=xCFP}
C {lab_pin.sym} 1440 -210 3 0 {name=p52 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1440 -320 1 0 {name=p53 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1460 -320 1 0 {name=p54 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1480 -320 1 0 {name=p55 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1220 -665 2 0 {name=p56 sig_type=std_logic lab=INP}
C {lab_pin.sym} 1780 -775 2 0 {name=p57 sig_type=std_logic lab=OUTN}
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
* 5 uW constant, 8 uW pulses of 100 us
.param pdc=5 pac=8 t0=1.6m tw=99u tp=200u
* ideal cancel current for the constant light
.param idc=\{resp*pdc+idark\}
* clocks: 25 kHz, 3 ns between the phases, start at ts
.param tk=40u td=\{tk/2\} tn=\{tk/2-3n\} ts=120u
"}
C {code_shown.sym} 720 -70 0 0 {name=NGSPICE only_toplevel=false value=".control
set num_threads=2
option klu
shell rm -f tb_tia_core_led.raw tb_tia_core_led.txt
save outp outn vcm popt phi1 phi2 vis#branch vdd#branch
tran 1u 2.4m uic
* more light gives a lower OUTP, thus the output is OUTN-OUTP
let light_uW=v(popt)
let i_signal_uA=1e6*i(vis)
let v_out_V=v(outn)-v(outp)
let vocm=(v(outp)+v(outn))/2
write tb_tia_core_led.raw light_uW i_signal_uA v_out_V vocm v(outp) v(outn) v(vcm)
meas tran i_off avg i_signal_uA from=1.75m to=1.79m
meas tran i_on avg i_signal_uA from=1.85m to=1.89m
meas tran v_off avg v_out_V from=1.75m to=1.79m
meas tran v_on avg v_out_V from=1.85m to=1.89m
let i_pp_uA=i_on-i_off
let v_pp_V=v_on-v_off
let gain_Mohm=v_pp_V/i_pp_uA
meas tran cm avg vocm from=1.5m to=1.58m
let cm_err_mV=1000*(cm-v(vcm)[length(time)-1])
let k=(v_out_V-v_off)/v_pp_V
meas tran t10 when k=0.1 td=1.79m rise=1
meas tran t90 when k=0.9 td=1.79m rise=1
let t_rise_us=1e6*(t90-t10)
let out_min_V=min(vecmin(v(outp)+10*(time lt 1.5m)),vecmin(v(outn)+10*(time lt 1.5m)))
let out_max_V=max(vecmax(v(outp)*(time ge 1.5m)),vecmax(v(outn)*(time ge 1.5m)))
echo i_pp_uA $&i_pp_uA > tb_tia_core_led.txt
echo v_pp_V $&v_pp_V >> tb_tia_core_led.txt
echo gain_Mohm $&gain_Mohm >> tb_tia_core_led.txt
echo cm_err_mV $&cm_err_mV >> tb_tia_core_led.txt
echo out_min_V $&out_min_V >> tb_tia_core_led.txt
echo out_max_V $&out_max_V >> tb_tia_core_led.txt
echo t_rise_us $&t_rise_us >> tb_tia_core_led.txt
let t_ms=1000*time
set hcopydevtype=svg
set color0=white
set color1=black
hardcopy led_1_light.svg light_uW vs t_ms xlimit 1.5 2.4 ylimit 0 15 title \\"Light power on the photodiode\\" xlabel ms ylabel uW
hardcopy led_2_current_voltage.svg i_signal_uA v_out_V vs t_ms xlimit 1.5 2.4 ylimit -1 7 title \\"Photocurrent after DC cancel [uA] and output voltage [V]\\" xlabel ms ylabel \\"uA, V\\"
hardcopy led_3_outputs.svg v(outp) v(outn) vocm vs t_ms title \\"Power-up, then the outputs during the light pulses\\" xlabel ms ylabel V
echo FINISHED: use launcher 2 in xschem
.endc
"}
C {devices/launcher.sym} 2010 -1500 0 0 {name=h58 descr="1. Netlist and simulate" tclcommand="set netlist_dir [file dirname [xschem get schname]]/simulations; file mkdir $netlist_dir; file copy -force $env(PDK_ROOT)/$env(PDK)/libs.tech/ngspice/spinit $netlist_dir/.spiceinit; xschem save; xschem netlist; xschem simulate"}
C {devices/launcher.sym} 2360 -1500 0 0 {name=h59 descr="2. Load waveforms" tclcommand="set f $netlist_dir/tb_tia_core_led; if \{![file exists $f.raw] || ![file exists $f.spice] || [file mtime $f.raw] < [file mtime $f.spice]\} \{alert_ \{No new result. Run launcher 1 and wait for FINISHED in the ngspice window.\}\} else \{xschem raw_read $f.raw tran; xschem redraw\}"}
C {title.sym} 20 1000 0 0 {name=l1 author="James Patrick"}
