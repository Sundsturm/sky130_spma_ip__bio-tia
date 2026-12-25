v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 110 -120 110 -60 {lab=#net1}
N 110 -120 210 -120 {lab=#net1}
N 210 -120 310 -120 {lab=#net1}
N 310 -120 310 -60 {lab=#net1}
N 350 -30 380 -30 {lab=INP}
N 420 -30 450 -30 {lab=INN}
N 40 -30 70 -30 {lab=INN}
N 730 -30 760 -30 {lab=INP}
N 490 0 490 60 {lab=#net2}
N 490 60 590 60 {lab=#net2}
N 590 60 690 60 {lab=#net2}
N 690 0 690 60 {lab=#net2}
N 210 -220 210 -200 {lab=VDD}
N 590 140 590 160 {lab=VSS}
N 210 -140 210 -120 {lab=#net1}
N 590 60 590 80 {lab=#net2}
N 140 -170 170 -170 {lab=#net3}
N 630 110 660 110 {lab=#net4}
N 1050 210 1170 210 {lab=VB3}
N 1050 410 1170 410 {lab=VB4}
N 1110 190 1110 210 {lab=VB3}
N 1110 390 1110 410 {lab=VB4}
N 1110 380 1110 390 {lab=VB4}
N 1110 180 1110 190 {lab=VB3}
N 1010 240 1010 280 {lab=#net5}
N 1210 240 1210 280 {lab=#net6}
N 1010 280 1010 380 {lab=#net5}
N 1210 280 1210 380 {lab=#net6}
N 310 0 310 280 {lab=#net5}
N 310 280 910 280 {lab=#net5}
N 110 -0 110 340 {lab=#net6}
N 110 340 1110 340 {lab=#net6}
N 1010 440 1010 480 {lab=#net7}
N 1210 440 1210 480 {lab=#net8}
N 1010 -340 1010 -200 {lab=#net9}
N 1210 -340 1210 -200 {lab=#net10}
N 490 -300 490 -60 {lab=#net10}
N 490 -300 1110 -300 {lab=#net10}
N 690 -240 690 -60 {lab=#net9}
N 690 -240 910 -240 {lab=#net9}
N 1010 -440 1010 -400 {lab=#net11}
N 1210 -440 1210 -400 {lab=#net12}
N 1050 -370 1170 -370 {lab=VB1}
N 1050 -170 1170 -170 {lab=VB2}
N 1010 -540 1010 -500 {lab=VDD}
N 1210 -540 1210 -500 {lab=VDD}
N 1010 540 1010 580 {lab=VSS}
N 1210 540 1210 580 {lab=VSS}
N 1110 -190 1110 -170 {lab=VB2}
N 1110 -200 1110 -190 {lab=VB2}
N 1110 -390 1110 -370 {lab=VB1}
N 1110 -400 1110 -390 {lab=VB1}
N 490 -450 490 -410 {lab=#net13}
N 690 -450 690 -410 {lab=#net14}
N 530 -380 650 -380 {lab=VPJ}
N 490 -550 490 -510 {lab=VDD}
N 690 -550 690 -510 {lab=VDD}
N 590 -400 590 -380 {lab=VPJ}
N 590 -410 590 -400 {lab=VPJ}
N 490 -350 490 -330 {lab=#net9}
N 490 -330 690 -200 {lab=#net9}
N 690 -350 690 -330 {lab=#net10}
N 490 -200 690 -330 {lab=#net10}
N 910 280 1010 280 {lab=#net5}
N 1110 340 1210 340 {lab=#net6}
N 1110 -300 1210 -300 {lab=#net10}
N 910 -240 1010 -240 {lab=#net9}
N 1150 -30 1180 -30 {lab=#net15}
N 840 -30 870 -30 {lab=#net16}
N 1350 70 1380 70 {lab=#net17}
N 1040 70 1070 70 {lab=#net18}
N 910 -100 910 -60 {lab=#net19}
N 910 -100 1010 -100 {lab=#net19}
N 1010 -140 1010 -100 {lab=#net19}
N 1010 -100 1110 -100 {lab=#net19}
N 1110 -100 1110 -60 {lab=#net19}
N 910 -0 1110 0 {lab=#net20}
N 1010 0 1010 180 {lab=#net20}
N 1110 40 1310 40 {lab=#net21}
N 1110 100 1110 140 {lab=#net22}
N 1110 140 1310 140 {lab=#net22}
N 1310 100 1310 140 {lab=#net22}
N 1210 140 1210 180 {lab=#net22}
N 1210 -140 1210 40 {lab=#net21}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 470 -30 0 0 {name=M3
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 710 -30 0 1 {name=M4
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 90 -30 0 0 {name=M1
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 330 -30 0 1 {name=M2
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 190 -170 0 0 {name=M27
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 610 110 0 1 {name=M28
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 40 -30 0 0 {name=p1 sig_type=std_logic lab=INN}
C {lab_pin.sym} 380 -30 3 0 {name=p2 sig_type=std_logic lab=INP}
C {lab_pin.sym} 420 -30 1 0 {name=p3 sig_type=std_logic lab=INN}
C {lab_pin.sym} 760 -30 2 0 {name=p4 sig_type=std_logic lab=INP}
C {lab_pin.sym} 210 -220 0 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 590 160 0 0 {name=p6 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1030 210 0 1 {name=M13
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1030 410 0 1 {name=M15
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1190 210 0 0 {name=M14
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1190 410 0 0 {name=M16
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 1110 180 2 0 {name=p7 sig_type=std_logic lab=VB3}
C {lab_pin.sym} 1110 380 2 0 {name=p8 sig_type=std_logic lab=VB4}
C {res.sym} 1010 510 0 0 {name=R5
value=1k
footprint=1206
device=resistor
m=1}
C {res.sym} 1210 510 0 0 {name=R6
value=1k
footprint=1206
device=resistor
m=1}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1030 -370 0 1 {name=M5
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1190 -370 0 0 {name=M6
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1030 -170 0 1 {name=M7
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1190 -170 0 0 {name=M8
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {res.sym} 1010 -470 0 0 {name=R3
value=1k
footprint=1206
device=resistor
m=1}
C {res.sym} 1210 -470 0 0 {name=R4
value=1k
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 1010 -540 2 0 {name=p9 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1210 -540 2 0 {name=p10 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1210 580 2 0 {name=p11 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1010 580 2 0 {name=p12 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1110 -200 2 0 {name=p13 sig_type=std_logic lab=VB2}
C {lab_pin.sym} 1110 -400 2 0 {name=p14 sig_type=std_logic lab=VB1}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 510 -380 0 1 {name=M21
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 670 -380 0 0 {name=M22
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {res.sym} 490 -480 0 0 {name=R7
value=1k
footprint=1206
device=resistor
m=1}
C {res.sym} 690 -480 0 0 {name=R8
value=1k
footprint=1206
device=resistor
m=1}
C {lab_pin.sym} 490 -550 2 0 {name=p15 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 690 -550 2 0 {name=p16 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 590 -410 2 0 {name=p17 sig_type=std_logic lab=VPJ}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 890 -30 0 0 {name=M9
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1130 -30 0 1 {name=M10
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1090 70 0 0 {name=M11
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1330 70 0 1 {name=M12
W=1
L=0.5
nf=1
mult=1
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 840 -30 3 0 {name=p18 sig_type=std_logic lab=VB5}
C {lab_pin.sym} 1040 70 3 0 {name=p19 sig_type=std_logic lab=VB5}
C {lab_pin.sym} 1180 -30 1 0 {name=p20 sig_type=std_logic lab=VB6}
C {lab_pin.sym} 1380 70 1 0 {name=p21 sig_type=std_logic lab=VB6}
