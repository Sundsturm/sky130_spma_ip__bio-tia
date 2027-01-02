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
L 4 -140 -770 260 -770 {}
L 4 260 -770 260 -450 {}
L 4 -140 -450 260 -450 {}
L 4 -140 -770 -140 -450 {}
L 4 280 -770 700 -770 {}
L 4 700 -770 700 -450 {}
L 4 280 -450 700 -450 {}
L 4 280 -770 280 -450 {}
L 4 720 -1460 1640 -1460 {}
L 4 1640 -1460 1640 -450 {}
L 4 720 -450 1640 -450 {}
L 4 720 -1460 720 -450 {}
B 2 1700 -1400 2700 -1070 {flags=graph,unlocked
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
vocm
vcm"
color="4 5 8 10"
dataset=-1
unitx=1
logx=0
logy=0
sim_type=tran
autoload=0
linewidth_mult=1.5}
B 2 1700 -1000 2700 -670 {flags=graph,unlocked
y1=-0.2
y2=1.2
ypos1=0
ypos2=2
divy=5
subdivy=1
unity=1
x1=0.00195
x2=0.00215
divx=8
subdivx=4
node="vod"
color="4"
dataset=-1
unitx=1
logx=0
logy=0
sim_type=tran
autoload=0
linewidth_mult=1.5}
B 2 1700 -600 2700 -270 {flags=graph,unlocked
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
node="vcmfb"
color="4"
dataset=-1
unitx=1
logx=0
logy=0
sim_type=tran
autoload=0
linewidth_mult=1.5}
T {Input chopper} 750 -795 0 0 0.25 0.25 {}
T {tia_core_ct_lp: power-up with the CT-CMFB, then a 1 V step} -120 -1530 0 0 0.6 0.6 {}
T {SUPPLY, REFERENCE} -120 -1445 0 0 0.4 0.4 {}
T {LOOP PROBE} -120 -755 0 0 0.4 0.4 {}
T {LOAD} 300 -755 0 0 0.4 0.4 {}
T {SENSOR, IDEAL R AND C, DUT} 740 -1445 0 0 0.4 0.4 {}
T {Outputs, common mode and VCM [V]} 1700 -1440 0 0 0.35 0.35 {}
T {Differential output [V]: step at 2 ms} 1700 -1040 0 0 0.35 0.35 {}
T {CMFB control voltage VCMFB [V]} 1700 -640 0 0 0.35 0.35 {}
N 360 -1330 360 -1310 {lab=CHOP}
N 360 -1250 360 -1230 {lab=VSS}
N 1130 -915 1160 -915 {lab=CHOP}
N 790 -690 770 -690 {lab=INN}
N 790 -670 770 -670 {lab=INP}
N 940 -690 960 -690 {lab=GN}
N 940 -670 960 -670 {lab=GP}
N 860 -750 860 -770 {lab=VDD}
N 880 -750 880 -770 {lab=CHOP}
N 860 -600 860 -580 {lab=VSS}
N -100 -1310 -100 -1330 {lab=VSS}
N -100 -1250 -100 -1230 {lab=0}
N -40 -1310 -40 -1330 {lab=VDD}
N -40 -1250 -40 -1230 {lab=VSS}
N 95 -1310 95 -1330 {lab=VCM}
N 95 -1250 95 -1230 {lab=VSS}
N 210 -1310 210 -1330 {lab=VDD}
N 210 -1250 210 -1230 {lab=VB4}
N -60 -640 -60 -660 {lab=INN}
N -60 -580 -60 -560 {lab=FBN}
N 110 -640 110 -660 {lab=INP}
N 110 -580 110 -560 {lab=FBP}
N 380 -640 380 -660 {lab=OUTP}
N 380 -580 380 -560 {lab=VSS}
N 540 -640 540 -660 {lab=OUTN}
N 540 -580 540 -560 {lab=VSS}
N 1160 -975 1130 -975 {lab=GN}
N 1160 -955 1130 -955 {lab=VCM}
N 1160 -935 1130 -935 {lab=GP}
N 1000 -1215 1260 -1215 {lab=FBN}
N 1320 -1215 1560 -1215 {lab=OUTP}
N 1000 -1305 1260 -1305 {lab=FBN}
N 1320 -1305 1560 -1305 {lab=OUTP}
N 1000 -1305 1000 -1215 {lab=FBN}
N 1000 -1215 1000 -1075 {lab=FBN}
N 1000 -1075 900 -1075 {lab=FBN}
N 900 -1075 780 -1075 {lab=FBN}
N 1560 -1305 1560 -1215 {lab=OUTP}
N 1560 -1215 1560 -965 {lab=OUTP}
N 1420 -965 1560 -965 {lab=OUTP}
N 780 -1075 780 -985 {lab=FBN}
N 900 -1075 900 -985 {lab=FBN}
N 1000 -695 1260 -695 {lab=FBP}
N 1320 -695 1560 -695 {lab=OUTN}
N 1000 -605 1260 -605 {lab=FBP}
N 1320 -605 1560 -605 {lab=OUTN}
N 1000 -605 1000 -695 {lab=FBP}
N 1000 -695 1000 -835 {lab=FBP}
N 1000 -835 900 -835 {lab=FBP}
N 900 -835 780 -835 {lab=FBP}
N 1560 -605 1560 -695 {lab=OUTN}
N 1560 -695 1560 -945 {lab=OUTN}
N 1420 -945 1560 -945 {lab=OUTN}
N 780 -835 780 -925 {lab=FBP}
N 900 -835 900 -925 {lab=FBP}
C {lab_pin.sym} -100 -1330 1 0 {name=p1 sig_type=std_logic lab=VSS}
C {lab_pin.sym} -100 -1230 3 0 {name=p2 sig_type=std_logic lab=0}
C {vsource.sym} -100 -1280 0 0 {name=VSS value="0" savecurrent=false}
C {lab_pin.sym} -40 -1330 1 0 {name=p3 sig_type=std_logic lab=VDD}
C {lab_pin.sym} -40 -1230 3 0 {name=p4 sig_type=std_logic lab=VSS}
C {vsource.sym} -40 -1280 0 0 {name=VDD value="pwl(0 0 100u \{vdd\})" savecurrent=false}
C {lab_pin.sym} 95 -1330 1 0 {name=p5 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 95 -1230 3 0 {name=p6 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 360 -1330 1 0 {name=pVCH1 sig_type=std_logic lab=CHOP}
C {lab_pin.sym} 360 -1230 3 0 {name=pVCH2 sig_type=std_logic lab=VSS}
C {vsource.sym} 360 -1280 0 0 {name=VCHOP value="pulse(0 \{vchop\} \{tdchop\} 1n 1n \{twchop\} \{tpchop\})" savecurrent=false}
C {vsource.sym} 95 -1280 0 0 {name=VCM value="pwl(0 0 100u \{vcm\})" savecurrent=false}
C {lab_pin.sym} 210 -1330 1 0 {name=p7 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 210 -1230 3 0 {name=p8 sig_type=std_logic lab=VB4}
C {isource.sym} 210 -1280 0 0 {name=IBIAS value="0.5u"}
C {lab_pin.sym} -60 -660 1 0 {name=p17 sig_type=std_logic lab=INN}
C {lab_pin.sym} -60 -560 3 0 {name=p18 sig_type=std_logic lab=FBN}
C {vsource.sym} -60 -610 0 0 {name=VPN value="dc 0" savecurrent=false}
C {lab_pin.sym} 110 -660 1 0 {name=p19 sig_type=std_logic lab=INP}
C {lab_pin.sym} 110 -560 3 0 {name=p20 sig_type=std_logic lab=FBP}
C {vsource.sym} 110 -610 0 0 {name=VPP value="dc 0" savecurrent=false}
C {lab_pin.sym} 380 -660 1 0 {name=p21 sig_type=std_logic lab=OUTP}
C {lab_pin.sym} 380 -560 3 0 {name=p22 sig_type=std_logic lab=VSS}
C {capa.sym} 380 -610 0 0 {name=CLP value="\{cl\}" m=1}
C {lab_pin.sym} 540 -660 1 0 {name=p23 sig_type=std_logic lab=OUTN}
C {lab_pin.sym} 540 -560 3 0 {name=p24 sig_type=std_logic lab=VSS}
C {capa.sym} 540 -610 0 0 {name=CLN value="\{cl\}" m=1}
C {tia_core_ct_lp.sym} 1290 -955 0 0 {name=x1}
C {lab_pin.sym} 1130 -915 0 0 {name=pCHOP sig_type=std_logic lab=CHOP}
C {chopper.sym} 1000 -570 0 0 {name=xCHI ltg=\{ltg\} linv=\{linv\} wptg=\{wptg\} wntg=\{wntg\} wpinv=\{wpinv\} wninv=\{wninv\}}
C {lab_pin.sym} 770 -690 0 0 {name=pCHI0 sig_type=std_logic lab=INN}
C {lab_pin.sym} 770 -670 0 0 {name=pCHI1 sig_type=std_logic lab=INP}
C {lab_pin.sym} 960 -690 2 0 {name=pCHI2 sig_type=std_logic lab=GN}
C {lab_pin.sym} 960 -670 2 0 {name=pCHI3 sig_type=std_logic lab=GP}
C {lab_pin.sym} 860 -770 0 0 {name=pCHI4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 880 -770 2 0 {name=pCHI5 sig_type=std_logic lab=CHOP}
C {lab_pin.sym} 860 -580 0 0 {name=pCHI6 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1240 -1075 1 0 {name=p25 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1270 -1075 1 0 {name=p26 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1340 -1075 1 0 {name=p27 sig_type=std_logic lab=VB4}
C {lab_pin.sym} 1130 -975 0 0 {name=p32 sig_type=std_logic lab=GN}
C {lab_pin.sym} 1130 -955 0 0 {name=p33 sig_type=std_logic lab=VCM}
C {lab_pin.sym} 1130 -935 0 0 {name=p34 sig_type=std_logic lab=GP}
C {res.sym} 1290 -1215 1 0 {name=RFN value="\{rf\}" footprint=1206 device=resistor m=1}
C {capa.sym} 1290 -1305 1 0 {name=CFN value="\{cf\}" m=1}
C {lab_pin.sym} 1000 -1075 2 0 {name=p35 sig_type=std_logic lab=FBN}
C {lab_pin.sym} 1560 -965 2 0 {name=p36 sig_type=std_logic lab=OUTP}
C {res.sym} 1290 -695 1 0 {name=RFP value="\{rf\}" footprint=1206 device=resistor m=1}
C {capa.sym} 1290 -605 1 0 {name=CFP value="\{cf\}" m=1}
C {lab_pin.sym} 1000 -835 2 0 {name=p37 sig_type=std_logic lab=FBP}
C {lab_pin.sym} 1560 -945 2 0 {name=p38 sig_type=std_logic lab=OUTN}
C {isource.sym} 780 -955 2 0 {name=IIN value="pulse(0 \{is\} 2m 1u)"}
C {capa.sym} 900 -955 0 0 {name=CPD value="\{cpd\}" m=1}
C {sky130_fd_pr/corner.sym} -120 -410 0 0 {name=CORNER only_toplevel=true corner=tt}
C {code_shown.sym} 60 -410 0 0 {name=PARAMS only_toplevel=false value=".param vdd=3.3 vcm=\{vdd/2\} cl=30p cpd=45p
* input chopper xCHI sizes in um: transmission gates, then inverter
.param ltg=0.5 wptg=3 wntg=1
.param linv=0.5 wpinv=3 wninv=1
* chopper clock VCHOP: 25 kHz, starts after the power-up
.param vchop=\{vdd\} fchop=25k tdchop=150u
.param tpchop=\{1/fchop\} twchop=\{tpchop/2-1n\}
.param rf=1meg cf=5p is=-0.5u
"}
C {code_shown.sym} 720 -410 0 0 {name=NGSPICE only_toplevel=false value=".control
set num_threads=2
* KLU is faster than the default solver
* KLU stops at the clock edges
option sparse
shell rm -f tb_tia_core_ct_lp_tran.raw tb_tia_core_ct_lp_tran.txt
save outp outn vcm vdd x1.vcmfb vdd#branch
tran 1u 2.4m uic
let vod=v(outp)-v(outn)
let vocm=(v(outp)+v(outn))/2
let vcmfb=v(x1.vcmfb)
let idd=-i(vdd)
write tb_tia_core_ct_lp_tran.raw v(outp) v(outn) v(vcm) v(vdd) vod vocm vcmfb idd
meas tran cm avg vocm from=1.8m to=2m
let cm_err_mV=1000*(cm-v(vcm)[length(time)-1])
let er=abs(vocm-cm)
meas tran tst when er=0.02 fall=last
let t_start_ms=1000*tst
meas tran vstep avg vod from=2.3m to=2.4m
meas tran t10 when vod=0.1 cross=1
meas tran t90 when vod=0.9 cross=1
let t_rise_us=1e6*(t90-t10)
echo cm_err_mV $&cm_err_mV > tb_tia_core_ct_lp_tran.txt
echo t_start_ms $&t_start_ms >> tb_tia_core_ct_lp_tran.txt
echo step_V $&vstep >> tb_tia_core_ct_lp_tran.txt
echo t_rise_us $&t_rise_us >> tb_tia_core_ct_lp_tran.txt
let t_ms=1000*time
set hcopydevtype=svg
set color0=white
set color1=black
hardcopy tran_1_power_up.svg v(outp) v(outn) v(vcm) vocm vs t_ms title \\"Power-up with the CT-CMFB, then a 1 V step at 2 ms\\" xlabel ms ylabel V
hardcopy tran_2_step.svg vod vs t_ms xlimit 1.98 2.06 title \\"Differential output: 1 V step\\" xlabel ms ylabel V
echo FINISHED: use launcher 2 in xschem
.endc
"}
C {devices/launcher.sym} 1800 -1500 0 0 {name=h39 descr="1. Netlist and simulate" tclcommand="set netlist_dir [file dirname [xschem get schname]]/simulations; file mkdir $netlist_dir; file copy -force $env(PDK_ROOT)/$env(PDK)/libs.tech/ngspice/spinit $netlist_dir/.spiceinit; xschem save; xschem netlist; xschem simulate"}
C {devices/launcher.sym} 2150 -1500 0 0 {name=h40 descr="2. Load waveforms" tclcommand="set f $netlist_dir/tb_tia_core_ct_lp_tran; if \{![file exists $f.raw] || ![file exists $f.spice] || [file mtime $f.raw] < [file mtime $f.spice]\} \{alert_ \{No new result. Run launcher 1 and wait for FINISHED in the ngspice window.\}\} else \{xschem raw_read $f.raw tran; xschem redraw\}"}
C {title.sym} 20 660 0 0 {name=l1 author="James Patrick"}
