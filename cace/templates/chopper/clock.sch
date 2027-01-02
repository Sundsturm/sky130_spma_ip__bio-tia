v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -770 640 -770 {}
L 4 640 -770 640 -130 {}
L 4 0 -130 640 -130 {}
L 4 0 -770 0 -130 {}
L 4 660 -770 1240 -770 {}
L 4 1240 -770 1240 -130 {}
L 4 660 -130 1240 -130 {}
L 4 660 -770 660 -130 {}
T {chopper: clock edges, clock power and residual current at 25 kHz} 20 -830 0 0 0.6 0.6 {}
T {SUPPLY AND STIMULUS} 20 -755 0 0 0.4 0.4 {}
T {DUT} 680 -755 0 0 0.4 0.4 {}
N 80 -640 80 -660 {lab=VDD}
N 80 -580 80 -560 {lab=VSS}
C {lab_pin.sym} 80 -660 1 0 {name=p1 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 80 -560 3 0 {name=p2 sig_type=std_logic lab=VSS}
C {vsource.sym} 80 -610 0 0 {name=VVDD value="\{vdd\}" savecurrent=false}
N 230 -640 230 -660 {lab=VSS}
N 230 -580 230 -560 {lab=0}
C {lab_pin.sym} 230 -660 1 0 {name=p3 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 230 -560 3 0 {name=p4 sig_type=std_logic lab=0}
C {vsource.sym} 230 -610 0 0 {name=VVSS value="0" savecurrent=false}
N 380 -640 380 -660 {lab=CHOP}
N 380 -580 380 -560 {lab=VSS}
C {lab_pin.sym} 380 -660 1 0 {name=p5 sig_type=std_logic lab=CHOP}
C {lab_pin.sym} 380 -560 3 0 {name=p6 sig_type=std_logic lab=VSS}
C {vsource.sym} 380 -610 0 0 {name=VCH value="pulse(0 \{vdd\} 2u 1n 1n \{tchop/2-1n\} \{tchop\})" savecurrent=false}
N 530 -640 530 -660 {lab=IN1}
N 530 -580 530 -560 {lab=VSS}
C {lab_pin.sym} 530 -660 1 0 {name=p7 sig_type=std_logic lab=IN1}
C {lab_pin.sym} 530 -560 3 0 {name=p8 sig_type=std_logic lab=VSS}
C {vsource.sym} 530 -610 0 0 {name=VI1 value="\{vpos\}" savecurrent=false}
N 80 -310 80 -330 {lab=IN2}
N 80 -250 80 -230 {lab=VSS}
C {lab_pin.sym} 80 -330 1 0 {name=p9 sig_type=std_logic lab=IN2}
C {lab_pin.sym} 80 -230 3 0 {name=p10 sig_type=std_logic lab=VSS}
C {vsource.sym} 80 -280 0 0 {name=VI2 value="\{vpos\}" savecurrent=false}
N 230 -310 230 -330 {lab=OUT1}
N 230 -250 230 -230 {lab=VSS}
C {lab_pin.sym} 230 -330 1 0 {name=p11 sig_type=std_logic lab=OUT1}
C {lab_pin.sym} 230 -230 3 0 {name=p12 sig_type=std_logic lab=VSS}
C {capa.sym} 230 -280 0 0 {name=CO1 value="\{cout\}" m=1}
N 380 -310 380 -330 {lab=OUT2}
N 380 -250 380 -230 {lab=VSS}
C {lab_pin.sym} 380 -330 1 0 {name=p13 sig_type=std_logic lab=OUT2}
C {lab_pin.sym} 380 -230 3 0 {name=p14 sig_type=std_logic lab=VSS}
C {capa.sym} 380 -280 0 0 {name=CO2 value="\{cout\}" m=1}
C {chopper.sym} 1085 -340 0 0 {name=x1
format="@name @pinlist @symname"}
N 965 -520 965 -560 {lab=CHOP}
C {lab_pin.sym} 965 -560 1 0 {name=p15 sig_type=std_logic lab=CHOP}
N 945 -520 945 -600 {lab=VDD}
C {lab_pin.sym} 945 -600 1 0 {name=p16 sig_type=std_logic lab=VDD}
N 1025 -460 1085 -460 {lab=OUT1}
C {lab_pin.sym} 1085 -460 2 0 {name=p17 sig_type=std_logic lab=OUT1}
N 875 -460 815 -460 {lab=IN1}
C {lab_pin.sym} 815 -460 0 0 {name=p18 sig_type=std_logic lab=IN1}
N 1025 -440 1085 -440 {lab=OUT2}
C {lab_pin.sym} 1085 -440 2 0 {name=p19 sig_type=std_logic lab=OUT2}
N 875 -440 815 -440 {lab=IN2}
C {lab_pin.sym} 815 -440 0 0 {name=p20 sig_type=std_logic lab=IN2}
N 945 -370 945 -330 {lab=VSS}
C {lab_pin.sym} 945 -330 3 0 {name=p21 sig_type=std_logic lab=VSS}
C {code_shown.sym} 1300 -770 0 0 {name=MODELS only_toplevel=false value=".lib CACE\{PDK_ROOT\}/CACE\{PDK\}/libs.tech/combined/sky130.lib.spice CACE\{corner\}
.include CACE\{DUT_path\}
.temp CACE\{temperature\}
.option SEED=CACE[CACE\{seed=12345\} + CACE\{iterations=0\}]
.param vdd=CACE\{vdd\} code=CACE\{code\}
* code: position and size. 0..2 = input, upper demodulator, lower demodulator. 3..5 = the same, small switches
.param pos=\{code>2 ? code-3 : code\} small=\{code>2 ? 1 : 0\}
* voltage of the nodes in tia_core_ct at each position
.param vpos=\{pos==0 ? vdd/2 : (pos==1 ? vdd-0.6 : 0.6)\}
* sizes in um, without a unit: the PDK scale is 1e-6
.param wntg=\{small ? (pos==2 ? 3 : 1) : (pos==2 ? 10 : 2)\}
.param wptg=\{small ? (pos==2 ? 1 : 3) : (pos==0 ? 4 : (pos==1 ? 10 : 2))\}
.param ltg=0.5 linv=0.5 wpinv=3 wninv=1
.param tchop=\{1/CACE\{fchop\}\} cout=0.6p vhalf=\{vdd/2\}
Vhalf half 0 \{vhalf\}
Vpos posn 0 \{vpos\}
"}
C {code_shown.sym} 1300 -400 0 0 {name=NGSPICE only_toplevel=false value=".control
set num_threads=CACE\{jobs\}
option method=gear
option reltol=1e-5
option abstol=1e-14
option chgtol=1e-17
tran 10u 113u 0 1u
* no result file if the simulation stopped early
let tend=time[length(time)-1]
if tend lt 112.9u
  echo INCOMPLETE SIMULATION
  quit
end
let vh=v(half)[0]
let vp=v(posn)[0]
meas tran d1 trig v(chop) val=$&vh rise=1 targ v(x1.nchop) val=$&vh fall=1
meas tran d2 trig v(chop) val=$&vh fall=1 targ v(x1.nchop) val=$&vh rise=1
* two full clock periods, from the middle of a phase
meas tran id avg i(vvdd) from=32u to=112u
meas tran a1 avg i(vi1) from=32u to=112u
meas tran a2 avg i(vi2) from=32u to=112u
meas tran pk max v(out1) from=32u to=112u
meas tran mn min v(out1) from=32u to=112u
let T_OV=max(d1,d2)
let P_CLK=-id*v(vdd)[0]
let I_RES=(a1-a2)/2
let V_GL=max(pk-vp,vp-mn)
echo $&T_OV $&P_CLK $&I_RES $&V_GL > CACE\{simpath\}/CACE\{filename\}_CACE\{N\}.data
.endc
"}
C {title.sym} 160 -30 0 0 {name=l1 author="James Patrick"}
