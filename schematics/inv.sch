v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -30 -20 -30 10 {lab=OUT}
N -30 -50 10 -50 {lab=AVDD}
N 10 -100 10 -50 {lab=AVDD}
N -30 -100 10 -100 {lab=AVDD}
N -30 -100 -30 -80 {lab=AVDD}
N -30 40 10 40 {lab=AVSS}
N 10 40 10 90 {lab=AVSS}
N -30 90 10 90 {lab=AVSS}
N -30 70 -30 90 {lab=AVSS}
N -90 -50 -70 -50 {lab=IN}
N -90 -50 -90 40 {lab=IN}
N -90 40 -70 40 {lab=IN}
N -30 -10 10 -10 {lab=OUT}
N -120 -10 -90 -10 {lab=IN}
N -90 -100 -30 -100 {lab=AVDD}
N -120 90 -30 90 {lab=AVSS}
N -120 -100 -90 -100 {lab=AVDD}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -50 -50 0 0 {name=M2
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -50 40 0 0 {name=M1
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
C {ipin.sym} -120 -10 0 0 {name=p1 lab=IN}
C {opin.sym} 10 -10 0 0 {name=p2 lab=OUT}
C {ipin.sym} -120 -100 0 0 {name=p3 lab=AVDD}
C {ipin.sym} -120 90 0 0 {name=p4 lab=AVSS}
