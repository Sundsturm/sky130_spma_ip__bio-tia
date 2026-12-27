v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -770 640 -770 {}
L 4 640 -770 640 -450 {}
L 4 0 -450 640 -450 {}
L 4 0 -770 0 -450 {}
L 4 0 -430 640 -430 {}
L 4 640 -430 640 -130 {}
L 4 0 -130 640 -130 {}
L 4 0 -430 0 -130 {}
L 4 660 -770 1240 -770 {}
L 4 1240 -770 1240 -130 {}
L 4 660 -130 1240 -130 {}
L 4 660 -770 660 -130 {}
T {2-bit_varcap: capacitance of each code} 20 -830 0 0 0.6 0.6 {}
T {SUPPLY AND STIMULUS} 20 -755 0 0 0.4 0.4 {}
T {CODE SELECT} 20 -415 0 0 0.4 0.4 {}
T {DUT} 680 -755 0 0 0.4 0.4 {}
N 80 -640 80 -660 {lab=VDD}
N 80 -580 80 -560 {lab=VSS}
N 230 -640 230 -660 {lab=VSS}
N 230 -580 230 -560 {lab=0}
N 380 -640 380 -660 {lab=IN}
N 380 -580 380 -560 {lab=VSS}
N 530 -640 530 -660 {lab=OUT}
N 530 -580 530 -560 {lab=VSS}
N 80 -310 80 -330 {lab=S1}
N 80 -250 80 -230 {lab=VSS}
N 230 -310 230 -330 {lab=S2}
N 230 -250 230 -230 {lab=VSS}
N 860 -440 800 -440 {lab=IN}
N 1050 -440 1110 -440 {lab=OUT}
C {lab_pin.sym} 80 -660 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 80 -560 3 0 {name=p2 sig_type=std_logic lab=VSS}
C {vsource.sym} 80 -610 0 0 {name=VVDD value="\{vdd\}" savecurrent=false}
C {lab_pin.sym} 230 -660 1 0 {name=p3 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 230 -560 3 0 {name=p4 sig_type=std_logic lab=0}
C {vsource.sym} 230 -610 0 0 {name=VVSS value="0" savecurrent=false}
C {lab_pin.sym} 380 -660 1 0 {name=p5 sig_type=std_logic lab=IN}
C {lab_pin.sym} 380 -560 3 0 {name=p6 sig_type=std_logic lab=VSS}
C {vsource.sym} 380 -610 0 0 {name=VIN value="\{vcm\}" savecurrent=false}
C {lab_pin.sym} 530 -660 1 0 {name=p7 sig_type=std_logic lab=OUT}
C {lab_pin.sym} 530 -560 3 0 {name=p8 sig_type=std_logic lab=VSS}
C {vsource.sym} 530 -610 0 0 {name=VOUT value="dc \{vcm\} ac 1" savecurrent=false}
C {lab_pin.sym} 80 -330 1 0 {name=p9 sig_type=std_logic lab=S1}
C {lab_pin.sym} 80 -230 3 0 {name=p10 sig_type=std_logic lab=VSS}
C {vsource.sym} 80 -280 0 0 {name=VS1 value="\{s1\}" savecurrent=false}
C {lab_pin.sym} 230 -330 1 0 {name=p11 sig_type=std_logic lab=S2}
C {lab_pin.sym} 230 -230 3 0 {name=p12 sig_type=std_logic lab=VSS}
C {vsource.sym} 230 -280 0 0 {name=VS2 value="\{s2\}" savecurrent=false}
C {2-bit_varcap.sym} 930 -450 0 0 {name=x1}
C {lab_pin.sym} 800 -440 0 0 {name=p13 sig_type=std_logic lab=IN}
C {lab_pin.sym} 1110 -440 2 0 {name=p14 sig_type=std_logic lab=OUT}
C {lab_pin.sym} 890 -500 1 0 {name=p15 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 890 -390 3 0 {name=p16 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 910 -500 1 0 {name=p17 sig_type=std_logic lab=S1}
C {lab_pin.sym} 930 -500 1 0 {name=p18 sig_type=std_logic lab=S2}
C {code_shown.sym} 1300 -770 0 0 {name=MODELS only_toplevel=false value=".lib CACE\{PDK_ROOT\}/CACE\{PDK\}/libs.tech/combined/sky130.lib.spice CACE\{corner\}
.include CACE\{DUT_path\}
.temp CACE\{temperature\}
.option SEED=CACE[CACE\{seed=12345\} + CACE\{iterations=0\}]
.param vdd=CACE\{vdd\} vcm=\{CACE\{vdd\}/2\} code=CACE\{code\}
* code 0..3 = 5p 15p 25p 35p
.param s1=\{(code==1)||(code==3) ? vdd : 0\} s2=\{code>=2 ? vdd : 0\} cnom=\{5+10*code\}
Vcref cref 0 dc 0 ac \{cnom\}
"}
C {code_shown.sym} 1300 -480 0 0 {name=NGSPICE only_toplevel=false value=".control
set num_threads=CACE\{jobs\}
op
ac dec 20 1k 1g
let c=abs(imag(i(vin)))/(2*pi*frequency)
let C_VAL=c[0]
let C_ERR=C_VAL/abs(v(cref)[0])/1e-12-1
echo $&C_VAL $&C_ERR > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.data
.endc
"}
C {title.sym} 160 -30 0 0 {name=l1 author="James Patrick"}
