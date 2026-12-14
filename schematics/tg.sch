v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -170 -290 -170 -270 {lab=NOT_S}
N -170 -0 -170 20 {lab=S}
N -220 -40 -200 -40 {lab=IN}
N -220 -230 -220 -40 {lab=IN}
N -220 -230 -200 -230 {lab=IN}
N -140 -230 -120 -230 {lab=OUT}
N -120 -230 -120 -40 {lab=OUT}
N -140 -40 -120 -40 {lab=OUT}
N -170 -230 -170 -190 {lab=AVDD}
N -170 -100 -170 -40 {lab=AVSS}
N -120 -140 -100 -140 {lab=OUT}
N -240 -140 -220 -140 {lab=IN}
N -260 -180 -170 -180 {lab=AVDD}
N -170 -190 -170 -180 {lab=AVDD}
N -260 -100 -170 -100 {lab=AVSS}
N -260 -140 -240 -140 {lab=IN}
N -260 20 -170 20 {lab=S}
N -260 -290 -170 -290 {lab=NOT_S}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -170 -20 3 0 {name=M1
W=\{wn\}
L=\{l\}
nf=1
mult=\{mn\}
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -170 -250 1 0 {name=M2
W=\{wp\}
L=\{l\}
nf=1
mult=\{mp\}
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {ipin.sym} -260 -180 0 0 {name=p1 lab=AVDD}
C {ipin.sym} -260 -100 0 0 {name=p2 lab=AVSS}
C {iopin.sym} -260 -140 2 0 {name=p3 lab=IN}
C {iopin.sym} -100 -140 0 0 {name=p4 lab=OUT}
C {ipin.sym} -260 20 0 0 {name=p5 lab=S}
C {ipin.sym} -260 -290 0 0 {name=p6 lab=NOT_S}
