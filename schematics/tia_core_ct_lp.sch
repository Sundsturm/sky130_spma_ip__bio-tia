v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
L 4 0 -640 2040 -640 {}
L 4 2040 -640 2040 1240 {}
L 4 0 1240 2040 1240 {}
L 4 0 -640 0 1240 {}
L 4 -0 -1440 0 -640 {}
L 4 0 -1440 2040 -1440 {}
L 4 2040 -1440 2040 -640 {}
L 4 1520 -1440 1520 -640 {}
P 4 1 1750 -1270 {}
T {TIA Core} 20 -620 0 0 0.4 0.4 {}
T {Bias Network} 20 -1420 0 0 0.4 0.4 {}
T {Ports} 1540 -1420 0 0 0.4 0.4 {}
T {VB4 is IBIAS input} 1750 -1270 0 0 0.4 0.4 {}
T {CT-CMFB: 5T OTA} 130 1160 0 0 0.3 0.3 {}
T {Output common-mode sense} 720 1160 0 0 0.3 0.3 {}
T {Cascode choppers: xCHU (PMOS side), xCHL (NMOS side). The input chopper is outside} 1200 1000 0 0 0.3 0.3 {}
T {Low-power version: 1 uA at VB4, 0.2 uA unit current inside} 20 -1460 0 0 0.3 0.3 {}
N 190 -120 190 -60 {lab=#net1}
N 190 -120 290 -120 {lab=#net1}
N 290 -120 390 -120 {lab=#net1}
N 390 -120 390 -60 {lab=#net1}
N 430 -30 460 -30 {lab=INP}
N 500 -30 530 -30 {lab=INN}
N 120 -30 150 -30 {lab=INN}
N 810 -30 840 -30 {lab=INP}
N 570 0 570 60 {lab=#net2}
N 570 60 670 60 {lab=#net2}
N 670 60 770 60 {lab=#net2}
N 770 0 770 60 {lab=#net2}
N 290 -220 290 -200 {lab=VDD}
N 670 140 670 160 {lab=VSS}
N 290 -140 290 -120 {lab=#net1}
N 670 60 670 80 {lab=#net2}
N 220 -170 250 -170 {lab=VB1T}
N 710 110 740 110 {lab=VB4T}
N 1130 210 1250 210 {lab=VB3}
N 1130 410 1250 410 {lab=VCMFB}
N 1190 190 1190 210 {lab=VB3}
N 1190 390 1190 410 {lab=VCMFB}
N 1190 380 1190 390 {lab=VCMFB}
N 1190 180 1190 190 {lab=VB3}
N 1090 280 1090 380 {lab=DL1}
N 1290 340 1290 380 {lab=DL2}
N 390 0 390 280 {lab=DL1}
N 390 280 990 280 {lab=DL1}
N 190 0 190 340 {lab=DL2}
N 190 340 1190 340 {lab=DL2}
N 1090 440 1090 480 {lab=#net5}
N 1290 440 1290 480 {lab=#net6}
N 1090 -340 1090 -240 {lab=DU1}
N 1290 -340 1290 -300 {lab=DU2}
N 570 -300 570 -60 {lab=DU2}
N 570 -300 1190 -300 {lab=DU2}
N 770 -240 770 -60 {lab=DU1}
N 770 -240 990 -240 {lab=DU1}
N 1090 -440 1090 -400 {lab=#net9}
N 1290 -440 1290 -400 {lab=#net10}
N 1130 -370 1250 -370 {lab=VB1}
N 1130 -170 1250 -170 {lab=VB2}
N 1090 -540 1090 -500 {lab=VDD}
N 1290 -540 1290 -500 {lab=VDD}
N 1090 540 1090 580 {lab=VSS}
N 1290 540 1290 580 {lab=VSS}
N 1190 -190 1190 -170 {lab=VB2}
N 1190 -200 1190 -190 {lab=VB2}
N 1190 -390 1190 -370 {lab=VB1}
N 1190 -400 1190 -390 {lab=VB1}
N 990 280 1090 280 {lab=DL1}
N 1190 340 1290 340 {lab=DL2}
N 1190 -300 1290 -300 {lab=DU2}
N 990 -240 1090 -240 {lab=DU1}
N 1230 -30 1260 -30 {lab=VB6}
N 920 -30 950 -30 {lab=VB5}
N 1430 70 1460 70 {lab=VB6}
N 1120 70 1150 70 {lab=VB5}
N 990 -100 990 -60 {lab=A1}
N 990 -100 1090 -100 {lab=A1}
N 1090 -140 1090 -100 {lab=A1}
N 1090 -100 1190 -100 {lab=A1}
N 1190 -100 1190 -60 {lab=A1}
N 990 0 1190 0 {lab=B1}
N 1090 0 1090 180 {lab=B1}
N 1190 40 1390 40 {lab=A2}
N 1190 100 1190 140 {lab=B2}
N 1190 140 1390 140 {lab=B2}
N 1390 100 1390 140 {lab=B2}
N 1290 140 1290 180 {lab=B2}
N 1290 -140 1290 40 {lab=A2}
N 1190 -100 1530 -100 {lab=A1}
N 1530 -100 1540 -100 {lab=A1}
N 1540 -100 1680 -100 {lab=A1}
N 1540 0 1540 40 {lab=#net13}
N 1540 -100 1540 -60 {lab=A1}
N 1540 20 1640 20 {lab=#net13}
N 1720 -70 1720 20 {lab=OUTP}
N 1720 -150 1720 -130 {lab=VDD}
N 1700 20 1720 20 {lab=OUTP}
N 1720 20 1740 20 {lab=OUTP}
N 1540 100 1540 140 {lab=B1}
N 1540 140 1680 140 {lab=B1}
N 1720 20 1720 110 {lab=OUTP}
N 1720 170 1720 190 {lab=VSS}
N 1740 20 1940 20 {lab=OUTP}
N 1530 340 1540 340 {lab=A2}
N 1540 340 1680 340 {lab=A2}
N 1540 440 1540 480 {lab=#net14}
N 1540 340 1540 380 {lab=A2}
N 1540 460 1640 460 {lab=#net14}
N 1720 370 1720 460 {lab=OUTN}
N 1720 290 1720 310 {lab=VDD}
N 1700 460 1720 460 {lab=OUTN}
N 1720 460 1740 460 {lab=OUTN}
N 1540 540 1540 580 {lab=B2}
N 1540 580 1680 580 {lab=B2}
N 1720 460 1720 550 {lab=OUTN}
N 1720 610 1720 630 {lab=VSS}
N 1740 460 1940 460 {lab=OUTN}
N 1050 -470 1070 -470 {lab=VSS}
N 1250 -470 1270 -470 {lab=VSS}
N 1670 -20 1670 0 {lab=VSS}
N 1670 420 1670 440 {lab=VSS}
N 1050 510 1070 510 {lab=VSS}
N 1250 510 1270 510 {lab=VSS}
N 1070 410 1090 410 {lab=VSS}
N 1290 410 1310 410 {lab=VSS}
N 1070 210 1090 210 {lab=VSS}
N 1290 210 1310 210 {lab=VSS}
N 1720 580 1740 580 {lab=VSS}
N 1720 140 1740 140 {lab=VSS}
N 750 -30 770 -30 {lab=VSS}
N 570 -30 590 -30 {lab=VSS}
N 650 110 670 110 {lab=VSS}
N 1170 -30 1190 -30 {lab=VSS}
N 1370 70 1390 70 {lab=VSS}
N 190 -30 230 -30 {lab=#net1}
N 230 -70 230 -30 {lab=#net1}
N 190 -70 230 -70 {lab=#net1}
N 350 -30 390 -30 {lab=#net1}
N 350 -70 350 -30 {lab=#net1}
N 350 -70 390 -70 {lab=#net1}
N 990 -30 1030 -30 {lab=A1}
N 1030 -70 1030 -30 {lab=A1}
N 990 -70 1030 -70 {lab=A1}
N 1190 70 1230 70 {lab=A2}
N 1230 40 1230 70 {lab=A2}
N 1070 -370 1090 -370 {lab=VDD}
N 1290 -370 1310 -370 {lab=VDD}
N 1070 -170 1090 -170 {lab=VDD}
N 1290 -170 1310 -170 {lab=VDD}
N 1720 -100 1740 -100 {lab=VDD}
N 1720 340 1740 340 {lab=VDD}
N 170 -990 190 -990 {lab=VSS}
N 230 -990 270 -990 {lab=VB4}
N 270 -1030 270 -990 {lab=VB4}
N 190 -1030 270 -1030 {lab=VB4}
N 190 -1030 190 -1020 {lab=VB4}
N 270 -1030 470 -1030 {lab=VB4}
N 190 -860 190 -820 {lab=#net20}
N 190 -760 190 -720 {lab=VSS}
N 150 -790 170 -790 {lab=VSS}
N 330 -990 350 -990 {lab=VSS}
N 390 -990 410 -990 {lab=VB4}
N 410 -990 430 -990 {lab=VB4}
N 430 -1030 430 -990 {lab=VB4}
N 350 -860 350 -820 {lab=#net21}
N 350 -760 350 -720 {lab=VSS}
N 310 -790 330 -790 {lab=VSS}
N 330 -1130 350 -1130 {lab=VDD}
N 350 -1100 350 -1020 {lab=VB1}
N 390 -1130 430 -1130 {lab=VB1}
N 430 -1130 430 -1090 {lab=VB1}
N 350 -1090 430 -1090 {lab=VB1}
N 350 -1200 350 -1160 {lab=#net22}
N 350 -1400 350 -1360 {lab=VDD}
N 310 -1330 330 -1330 {lab=VSS}
N 190 -1300 190 -1030 {lab=VB4}
N 490 -990 510 -990 {lab=VSS}
N 550 -990 570 -990 {lab=VB4}
N 570 -990 590 -990 {lab=VB4}
N 510 -860 510 -820 {lab=#net23}
N 490 -1230 510 -1230 {lab=VDD}
N 490 -1130 510 -1130 {lab=VDD}
N 590 -1030 590 -990 {lab=VB4}
N 470 -1030 590 -1030 {lab=VB4}
N 510 -1100 510 -1020 {lab=VB2}
N 510 -1100 510 -1090 {lab=VB2}
N 550 -1130 590 -1130 {lab=VB2}
N 590 -1130 590 -1090 {lab=VB2}
N 510 -1090 590 -1090 {lab=VB2}
N 510 -1200 510 -1160 {lab=#net24}
N 550 -1230 590 -1230 {lab=VB2}
N 590 -1230 590 -1130 {lab=VB2}
N 510 -1400 510 -1360 {lab=VDD}
N 470 -790 490 -790 {lab=VSS}
N 350 -1300 350 -1200 {lab=#net22}
N 510 -1300 510 -1260 {lab=#net25}
N 650 -1130 670 -1130 {lab=VDD}
N 670 -1400 670 -1360 {lab=VDD}
N 470 -1330 490 -1330 {lab=VSS}
N 670 -1300 670 -1260 {lab=#net26}
N 670 -1260 670 -1160 {lab=#net26}
N 630 -1330 650 -1330 {lab=VSS}
N 710 -1130 750 -1130 {lab=VB1}
N 670 -1100 670 -1020 {lab=VB3}
N 670 -960 670 -920 {lab=#net27}
N 710 -990 750 -990 {lab=VB3}
N 750 -1030 750 -990 {lab=VB3}
N 670 -1030 750 -1030 {lab=VB3}
N 710 -890 750 -890 {lab=VB3}
N 750 -990 750 -890 {lab=VB3}
N 510 -760 510 -720 {lab=VSS}
N 190 -960 190 -860 {lab=#net20}
N 350 -960 350 -860 {lab=#net21}
N 510 -960 510 -860 {lab=#net23}
N 630 -790 650 -790 {lab=VSS}
N 670 -760 670 -720 {lab=VSS}
N 670 -860 670 -820 {lab=#net28}
N 810 -1240 830 -1240 {lab=VDD}
N 870 -1240 910 -1240 {lab=#net29}
N 750 -1130 750 -1090 {lab=VB1}
N 830 -1400 830 -1360 {lab=VDD}
N 810 -1130 830 -1130 {lab=#net29}
N 870 -1130 910 -1130 {lab=VB5}
N 830 -1210 830 -1160 {lab=#net29}
N 910 -1240 910 -1200 {lab=#net29}
N 830 -1200 910 -1200 {lab=#net29}
N 830 -1360 830 -1270 {lab=VDD}
N 830 -1100 830 -1090 {lab=VB5}
N 830 -1090 910 -1090 {lab=VB5}
N 910 -1130 910 -1090 {lab=VB5}
N 650 -990 670 -990 {lab=VSS}
N 650 -890 670 -890 {lab=VSS}
N 810 -1170 810 -1130 {lab=#net29}
N 810 -1170 830 -1170 {lab=#net29}
N 810 -990 830 -990 {lab=VSS}
N 830 -1090 830 -1020 {lab=VB5}
N 870 -990 910 -990 {lab=VB4T}
N 830 -960 830 -750 {lab=VSS}
N 970 -890 990 -890 {lab=VSS}
N 970 -990 990 -990 {lab=VSS}
N 970 -1130 990 -1130 {lab=VDD}
N 990 -930 1070 -930 {lab=#net30}
N 1030 -890 1070 -890 {lab=#net30}
N 1070 -930 1070 -890 {lab=#net30}
N 990 -860 990 -720 {lab=VSS}
N 1030 -990 1070 -990 {lab=VB6}
N 1070 -1030 1070 -990 {lab=VB6}
N 990 -1030 1070 -1030 {lab=VB6}
N 990 -1030 990 -1020 {lab=VB6}
N 990 -1090 990 -1030 {lab=VB6}
N 1030 -1130 1070 -1130 {lab=VB1T}
N 1070 -1130 1070 -1090 {lab=VB1T}
N 990 -1400 990 -1170 {lab=VDD}
N 990 -1170 990 -1160 {lab=VDD}
N 830 -750 830 -720 {lab=VSS}
N 990 -960 990 -920 {lab=#net30}
N 990 -1100 990 -1090 {lab=VB6}
N 1130 -1130 1150 -1130 {lab=VDD}
N 1150 -1400 1150 -1360 {lab=VDD}
N 1150 -1200 1150 -1160 {lab=#net31}
N 1110 -1330 1130 -1330 {lab=VSS}
N 910 -1030 910 -990 {lab=VB4T}
N 1150 -1300 1150 -1200 {lab=#net31}
N 1130 -990 1150 -990 {lab=VSS}
N 1190 -990 1230 -990 {lab=VB4T}
N 1230 -1030 1230 -990 {lab=VB4T}
N 1150 -1030 1230 -1030 {lab=VB4T}
N 1150 -1030 1150 -1020 {lab=VB4T}
N 1150 -1090 1150 -1030 {lab=VB4T}
N 1150 -1100 1150 -1090 {lab=VB4T}
N 1190 -1130 1230 -1130 {lab=VB1}
N 1230 -1130 1230 -1090 {lab=VB1}
N 1150 -960 1150 -820 {lab=VSS}
N 1150 -820 1150 -720 {lab=VSS}
N 1290 -1130 1310 -1130 {lab=VDD}
N 1310 -1200 1310 -1160 {lab=VDD}
N 1310 -1300 1310 -1200 {lab=VDD}
N 1290 -990 1310 -990 {lab=VSS}
N 1350 -990 1390 -990 {lab=VB4T}
N 1390 -1030 1390 -990 {lab=VB4T}
N 1310 -1030 1310 -1020 {lab=VB1T}
N 1310 -1090 1310 -1030 {lab=VB1T}
N 1310 -1100 1310 -1090 {lab=VB1T}
N 1350 -1130 1390 -1130 {lab=VB1T}
N 1390 -1130 1390 -1090 {lab=VB1T}
N 1310 -960 1310 -820 {lab=VSS}
N 1310 -1090 1390 -1090 {lab=VB1T}
N 1310 -1400 1310 -1300 {lab=VDD}
N 1310 -820 1310 -720 {lab=VSS}
N 1620 -1340 1680 -1340 {lab=VDD}
N 1620 -1300 1680 -1300 {lab=VSS}
N 1620 -1260 1680 -1260 {lab=VB4}
N 1620 -1220 1680 -1220 {lab=INN}
N 1620 -1180 1680 -1180 {lab=INP}
N 1620 -1140 1680 -1140 {lab=OUTP}
N 1620 -1100 1680 -1100 {lab=OUTN}
N 1520 140 1540 140 {lab=B1}
N 1520 580 1540 580 {lab=B2}
N 290 -170 310 -170 {lab=VDD}
N 1620 -1060 1680 -1060 {lab=VCM}
N 290 640 290 670 {lab=VDD}
N 220 700 250 700 {lab=VB1T}
N 290 700 310 700 {lab=VDD}
N 290 730 290 760 {lab=#net_t}
N 190 760 290 760 {lab=#net_t}
N 290 760 390 760 {lab=#net_t}
N 190 760 190 780 {lab=#net_t}
N 190 780 190 790 {lab=#net_t}
N 390 760 390 780 {lab=#net_t}
N 390 780 390 790 {lab=#net_t}
N 120 820 150 820 {lab=VCM}
N 430 820 460 820 {lab=VCMS}
N 190 820 230 820 {lab=#net_t}
N 230 820 230 780 {lab=#net_t}
N 230 780 190 780 {lab=#net_t}
N 390 820 350 820 {lab=#net_t}
N 350 820 350 780 {lab=#net_t}
N 350 780 390 780 {lab=#net_t}
N 190 850 190 900 {lab=#net_d}
N 190 900 190 920 {lab=#net_d}
N 190 900 290 900 {lab=#net_d}
N 290 900 290 950 {lab=#net_d}
N 230 950 290 950 {lab=#net_d}
N 290 950 350 950 {lab=#net_d}
N 390 850 390 890 {lab=VCMFB}
N 390 890 390 920 {lab=VCMFB}
N 170 950 190 950 {lab=VSS}
N 390 950 410 950 {lab=VSS}
N 190 980 190 1010 {lab=#net_R24}
N 150 1040 170 1040 {lab=VSS}
N 190 1070 190 1100 {lab=VSS}
N 390 980 390 1010 {lab=#net_R25}
N 350 1040 370 1040 {lab=VSS}
N 390 1070 390 1100 {lab=VSS}
N 390 890 560 890 {lab=VCMFB}
N 560 890 590 890 {lab=VCMFB}
N 560 890 560 920 {lab=VCMFB}
N 520 950 540 950 {lab=VSS}
N 560 980 560 1010 {lab=#net_k}
N 560 1070 560 1100 {lab=VSS}
N 760 740 920 740 {lab=OUTP}
N 920 740 980 740 {lab=OUTP}
N 760 740 760 770 {lab=OUTP}
N 920 740 920 770 {lab=OUTP}
N 720 800 740 800 {lab=VSS}
N 760 830 760 880 {lab=VCMS}
N 760 880 760 930 {lab=VCMS}
N 920 830 920 880 {lab=VCMS}
N 920 880 920 930 {lab=VCMS}
N 760 880 920 880 {lab=VCMS}
N 920 880 980 880 {lab=VCMS}
N 720 960 740 960 {lab=VSS}
N 760 990 760 1020 {lab=OUTN}
N 920 990 920 1020 {lab=OUTN}
N 760 1020 920 1020 {lab=OUTN}
N 920 1020 980 1020 {lab=OUTN}
N 1090 -220 1090 -200 {lab=SU1}
N 1290 -220 1290 -200 {lab=SU2}
N 1090 240 1090 260 {lab=SL1}
N 1290 240 1290 260 {lab=SL2}
N 1270 800 1230 800 {lab=DU1}
N 1270 820 1230 820 {lab=DU2}
N 1420 800 1460 800 {lab=SU1}
N 1420 820 1460 820 {lab=SU2}
N 1340 740 1340 710 {lab=VDD}
N 1360 740 1360 710 {lab=CHOP}
N 1340 890 1340 910 {lab=VSS}
N 1650 800 1610 800 {lab=DL1}
N 1650 820 1610 820 {lab=DL2}
N 1800 800 1840 800 {lab=SL1}
N 1800 820 1840 820 {lab=SL2}
N 1720 740 1720 710 {lab=VDD}
N 1740 740 1740 710 {lab=CHOP}
N 1720 890 1720 910 {lab=VSS}
N 1620 -1020 1680 -1020 {lab=CHOP}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 550 -30 0 0 {name=M3
W=5
L=4
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 790 -30 0 1 {name=M4
W=5
L=4
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 170 -30 0 0 {name=M1
W=13.7
L=2
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 410 -30 0 1 {name=M2
W=13.7
L=2
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 270 -170 0 0 {name=M27
W=3.75
L=12
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 690 110 0 1 {name=M28
W=1.5
L=12
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 120 -30 0 0 {name=p1 sig_type=std_logic lab=INN}
C {lab_pin.sym} 460 -30 3 0 {name=p2 sig_type=std_logic lab=INP}
C {lab_pin.sym} 500 -30 1 0 {name=p3 sig_type=std_logic lab=INN}
C {lab_pin.sym} 840 -30 2 0 {name=p4 sig_type=std_logic lab=INP}
C {lab_pin.sym} 290 -220 0 0 {name=p5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 670 160 0 0 {name=p6 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1110 210 0 1 {name=M13
W=2.1
L=2
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1110 410 0 1 {name=M15
W=1.45
L=4
nf=1
mult=6
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1270 210 0 0 {name=M14
W=2.1
L=2
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1270 410 0 0 {name=M16
W=1.45
L=4
nf=1
mult=6
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 1190 180 2 0 {name=p7 sig_type=std_logic lab=VB3}
C {lab_pin.sym} 1190 380 2 0 {name=p8 sig_type=std_logic lab=VCMFB}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1110 -370 0 1 {name=M5
W=3.85
L=12
nf=1
mult=6
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1270 -370 0 0 {name=M6
W=3.85
L=12
nf=1
mult=6
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1110 -170 0 1 {name=M7
W=7.6
L=2
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1270 -170 0 0 {name=M8
W=7.6
L=2
nf=1
mult=4
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 1090 -540 2 0 {name=p9 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1290 -540 2 0 {name=p10 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1290 580 2 0 {name=p11 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1090 580 2 0 {name=p12 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1190 -200 2 0 {name=p13 sig_type=std_logic lab=VB2}
C {lab_pin.sym} 1190 -400 2 0 {name=p14 sig_type=std_logic lab=VB1}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 970 -30 0 0 {name=M9
W=8.06
L=2
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1210 -30 0 1 {name=M10
W=2.86
L=2
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1170 70 0 0 {name=M11
W=8.06
L=2
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1410 70 0 1 {name=M12
W=2.86
L=2
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 920 -30 3 0 {name=p18 sig_type=std_logic lab=VB5}
C {lab_pin.sym} 1120 70 3 0 {name=p19 sig_type=std_logic lab=VB5}
C {lab_pin.sym} 1260 -30 1 0 {name=p20 sig_type=std_logic lab=VB6}
C {lab_pin.sym} 1460 70 1 0 {name=p21 sig_type=std_logic lab=VB6}
C {lab_pin.sym} 220 -170 0 0 {name=p22 sig_type=std_logic lab=VB1T}
C {lab_pin.sym} 740 110 2 0 {name=p23 sig_type=std_logic lab=VB4T}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1540 -30 0 0 {name=CZ1 model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1700 -100 0 0 {name=M17
W=17.28
L=0.8
nf=1
mult=8
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/res_high_po_1p41.sym} 1670 20 1 0 {name=RZ1
L=300
model=res_high_po_1p41
spiceprefix=X
mult=1}
C {lab_pin.sym} 1720 -150 0 0 {name=p24 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1940 20 2 0 {name=p25 sig_type=std_logic lab=OUTP}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1700 140 0 0 {name=M18
W=6.24
L=0.8
nf=1
mult=8
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 1720 190 0 0 {name=p26 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1700 340 0 0 {name=M19
W=17.28
L=0.8
nf=1
mult=8
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 1720 290 0 0 {name=p27 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1700 580 0 0 {name=M20
W=6.24
L=0.8
nf=1
mult=8
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 1720 630 0 0 {name=p28 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1940 460 2 0 {name=p29 sig_type=std_logic lab=OUTN}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1090 -470 0 0 {name=R3[5:0]
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1290 -470 0 0 {name=R4[5:0]
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1090 510 0 0 {name=R5[5:0]
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1290 510 0 0 {name=R6[5:0]
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {sky130_fd_pr/res_high_po_1p41.sym} 1670 460 1 0 {name=RZ2
L=300
model=res_high_po_1p41
spiceprefix=X
mult=1}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1540 70 2 1 {name=CZ2 model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1540 410 0 0 {name=CZ3 model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1540 510 2 1 {name=CZ4 model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
C {lab_pin.sym} 1050 -470 0 0 {name=p41 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1250 -470 0 0 {name=p42 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1670 -20 1 0 {name=p43 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1670 420 1 0 {name=p44 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1050 510 0 0 {name=p45 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1250 510 0 0 {name=p46 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1070 410 0 0 {name=p61 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1310 410 2 0 {name=p62 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1070 210 0 0 {name=p63 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1310 210 2 0 {name=p64 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1740 580 2 0 {name=p65 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1740 140 2 0 {name=p66 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 750 -30 0 0 {name=p67 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 590 -30 2 0 {name=p68 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 650 110 0 0 {name=p69 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1170 -30 0 0 {name=p70 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1370 70 0 0 {name=p71 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1070 -370 0 0 {name=p74 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1310 -370 2 0 {name=p75 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1070 -170 0 0 {name=p76 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1310 -170 2 0 {name=p77 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1740 -100 2 0 {name=p78 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1740 340 2 0 {name=p79 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 170 -990 0 0 {name=p82 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 210 -990 0 1 {name=M26
W=1.45
L=12
nf=1
mult=5
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 370 -990 0 1 {name=M29
W=1.45
L=12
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
C {lab_pin.sym} 190 -720 2 0 {name=p83 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 190 -790 0 0 {name=R9[4:0]
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 150 -790 0 0 {name=p84 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 330 -990 0 0 {name=p85 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 350 -720 2 0 {name=p86 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 350 -790 0 0 {name=R10
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 310 -790 0 0 {name=p87 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 370 -1130 0 1 {name=M30
W=3.85
L=12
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
C {lab_pin.sym} 330 -1130 0 0 {name=p88 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 350 -1400 2 0 {name=p89 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 350 -1330 0 0 {name=R11
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 310 -1330 0 0 {name=p90 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 190 -1300 2 0 {name=p91 sig_type=std_logic lab=VB4}
C {lab_pin.sym} 430 -1090 2 0 {name=p93 sig_type=std_logic lab=VB1}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 530 -990 0 1 {name=M31
W=1.45
L=12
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
C {lab_pin.sym} 490 -990 0 0 {name=p94 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 530 -1230 0 1 {name=M32
W=0.8
L=4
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
C {lab_pin.sym} 490 -1230 0 0 {name=p95 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 530 -1130 0 1 {name=M33
W=7.6
L=2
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
C {lab_pin.sym} 490 -1130 0 0 {name=p96 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 590 -1090 2 0 {name=p97 sig_type=std_logic lab=VB2}
C {lab_pin.sym} 510 -1400 2 0 {name=p98 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 510 -790 0 0 {name=R12
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 470 -790 0 0 {name=p99 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 690 -1130 0 1 {name=M34
W=3.85
L=12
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
C {lab_pin.sym} 650 -1130 0 0 {name=p100 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 670 -1400 2 0 {name=p101 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 510 -1330 0 0 {name=R13
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 470 -1330 0 0 {name=p102 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 670 -1330 0 0 {name=R14
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 630 -1330 0 0 {name=p103 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 750 -1090 2 0 {name=p104 sig_type=std_logic lab=VB1}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 690 -990 0 1 {name=M35
W=2.1
L=2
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 690 -890 0 1 {name=M36
W=0.6
L=8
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
C {lab_pin.sym} 510 -720 2 0 {name=p105 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 670 -790 0 0 {name=R15
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 630 -790 0 0 {name=p106 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 670 -720 2 0 {name=p107 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 750 -1030 2 0 {name=p108 sig_type=std_logic lab=VB3}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 850 -1240 0 1 {name=M37
W=9.82
L=0.8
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
C {lab_pin.sym} 810 -1240 0 0 {name=p109 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 830 -1400 2 0 {name=p111 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 850 -1130 0 1 {name=M38
W=12.1
L=2
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 910 -1090 2 0 {name=p113 sig_type=std_logic lab=VB5}
C {lab_pin.sym} 650 -990 0 0 {name=p110 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 650 -890 0 0 {name=p114 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 850 -990 0 1 {name=M39
W=1.5
L=12
nf=1
mult=3
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 810 -990 0 0 {name=p112 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 910 -1030 2 0 {name=p115 sig_type=std_logic lab=VB4T}
C {lab_pin.sym} 830 -720 2 0 {name=p116 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 970 -890 0 0 {name=p117 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 970 -990 0 0 {name=p118 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1010 -1130 0 1 {name=M42
W=3.75
L=12
nf=1
mult=3
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 970 -1130 0 0 {name=p119 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1010 -890 0 1 {name=M40
W=3.55
L=0.8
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1010 -990 0 1 {name=M41
W=4.3
L=2
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=nfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 990 -720 2 0 {name=p120 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1070 -1030 2 0 {name=p121 sig_type=std_logic lab=VB6}
C {lab_pin.sym} 1070 -1090 2 0 {name=p122 sig_type=std_logic lab=VB1T}
C {lab_pin.sym} 990 -1400 2 0 {name=p123 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1170 -1130 0 1 {name=M45
W=3.85
L=12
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
C {lab_pin.sym} 1130 -1130 0 0 {name=p124 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1150 -1400 2 0 {name=p125 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 1150 -1330 0 0 {name=R20
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 1110 -1330 0 0 {name=p126 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1130 -990 0 0 {name=p127 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1170 -990 0 1 {name=M46
W=1.5
L=12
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
C {lab_pin.sym} 1230 -1030 2 0 {name=p128 sig_type=std_logic lab=VB4T}
C {lab_pin.sym} 1230 -1090 2 0 {name=p129 sig_type=std_logic lab=VB1}
C {lab_pin.sym} 1150 -720 2 0 {name=p130 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1330 -1130 0 1 {name=M48
W=3.75
L=12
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
C {lab_pin.sym} 1290 -1130 0 0 {name=p131 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1290 -990 0 0 {name=p132 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1330 -990 0 1 {name=M47
W=1.5
L=12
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
C {lab_pin.sym} 1390 -1030 2 0 {name=p133 sig_type=std_logic lab=VB4T}
C {lab_pin.sym} 1390 -1090 2 0 {name=p134 sig_type=std_logic lab=VB1T}
C {lab_pin.sym} 1310 -720 2 0 {name=p135 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1310 -1400 2 0 {name=p136 sig_type=std_logic lab=VDD}
C {iopin.sym} 1620 -1340 2 0 {name=p137 lab=VDD}
C {iopin.sym} 1620 -1300 2 0 {name=p138 lab=VSS}
C {iopin.sym} 1620 -1260 2 0 {name=p139 lab=VB4}
C {iopin.sym} 1620 -1220 2 0 {name=p140 lab=INN}
C {iopin.sym} 1620 -1180 2 0 {name=p141 lab=INP}
C {iopin.sym} 1620 -1140 2 0 {name=p142 lab=OUTP}
C {iopin.sym} 1620 -1100 2 0 {name=p143 lab=OUTN}
C {lab_pin.sym} 1680 -1340 2 0 {name=p144 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1680 -1300 2 0 {name=p145 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 1680 -1260 2 0 {name=p146 sig_type=std_logic lab=VB4}
C {lab_pin.sym} 1680 -1220 2 0 {name=p147 sig_type=std_logic lab=INN}
C {lab_pin.sym} 1680 -1180 2 0 {name=p148 sig_type=std_logic lab=INP}
C {lab_pin.sym} 1680 -1140 2 0 {name=p149 sig_type=std_logic lab=OUTP}
C {lab_pin.sym} 1680 -1100 2 0 {name=p150 sig_type=std_logic lab=OUTN}
C {lab_pin.sym} 1090 100 0 0 {name=p151 sig_type=std_logic lab=B1}
C {lab_pin.sym} 1390 40 2 0 {name=p152 sig_type=std_logic lab=A2}
C {lab_pin.sym} 1390 140 2 0 {name=p153 sig_type=std_logic lab=B2}
C {lab_pin.sym} 1540 -100 1 0 {name=p154 sig_type=std_logic lab=A1}
C {lab_pin.sym} 1520 140 0 0 {name=p155 sig_type=std_logic lab=B1}
C {lab_pin.sym} 1530 340 0 0 {name=p156 sig_type=std_logic lab=A2}
C {lab_pin.sym} 1520 580 0 0 {name=p157 sig_type=std_logic lab=B2}
C {lab_pin.sym} 310 -170 2 0 {name=p158 sig_type=std_logic lab=VDD}
C {iopin.sym} 1620 -1060 2 0 {name=p171 lab=VCM}
C {lab_pin.sym} 1680 -1060 2 0 {name=p172 sig_type=std_logic lab=VCM}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 270 700 0 0 {name=M21
W=3.75
L=12
nf=1
mult=2
ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')"
pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')"
as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')"
ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')"
nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')"
sa=0 sb=0 sd=0
model=pfet_g5v0d10v5
spiceprefix=X
}
C {lab_pin.sym} 290 640 2 0 {name=p301 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 220 700 0 0 {name=p302 sig_type=std_logic lab=VB1T}
C {lab_pin.sym} 310 700 2 0 {name=p303 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 170 820 0 0 {name=M22
W=2.3
L=4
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
C {lab_pin.sym} 120 820 0 0 {name=p304 sig_type=std_logic lab=VCM}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 410 820 0 1 {name=M23
W=2.3
L=4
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
C {lab_pin.sym} 460 820 2 0 {name=p305 sig_type=std_logic lab=VCMS}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 210 950 0 1 {name=M24
W=1.45
L=4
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
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 370 950 0 0 {name=M25
W=1.45
L=4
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
C {lab_pin.sym} 170 950 0 0 {name=p306 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 410 950 2 0 {name=p307 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 190 1040 0 0 {name=R24
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 150 1040 0 0 {name=p308 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 190 1100 2 0 {name=p309 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 390 1040 0 0 {name=R25
L=38
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 350 1040 0 0 {name=p310 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 390 1100 2 0 {name=p311 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 590 890 2 0 {name=p312 sig_type=std_logic lab=VCMFB}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 560 950 0 0 {name=RK
L=60
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 520 950 0 0 {name=p313 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/cap_mim_m3_1.sym} 560 1040 0 0 {name=CK model=cap_mim_m3_1 W=22.2 L=22.2 MF=4 spiceprefix=X}
C {lab_pin.sym} 560 1100 2 0 {name=p314 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 980 740 2 0 {name=p315 sig_type=std_logic lab=OUTP}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 760 800 0 0 {name=RCP
L=175
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 720 800 0 0 {name=p316 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/cap_mim_m3_1.sym} 920 800 0 0 {name=CCP model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
C {lab_pin.sym} 980 880 2 0 {name=p317 sig_type=std_logic lab=VCMS}
C {sky130_fd_pr/res_xhigh_po_0p35.sym} 760 960 0 0 {name=RCN
L=175
model=res_xhigh_po_0p35
spiceprefix=X
mult=1}
C {lab_pin.sym} 720 960 0 0 {name=p318 sig_type=std_logic lab=VSS}
C {sky130_fd_pr/cap_mim_m3_1.sym} 920 960 0 0 {name=CCN model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
C {lab_pin.sym} 980 1020 2 0 {name=p319 sig_type=std_logic lab=OUTN}
C {lab_pin.sym} 1090 -220 2 0 {name=p401 sig_type=std_logic lab=SU1}
C {lab_pin.sym} 1290 -220 2 0 {name=p402 sig_type=std_logic lab=SU2}
C {lab_pin.sym} 1090 260 2 0 {name=p403 sig_type=std_logic lab=SL1}
C {lab_pin.sym} 1290 260 2 0 {name=p404 sig_type=std_logic lab=SL2}
C {lab_pin.sym} 1090 -320 0 0 {name=p405 sig_type=std_logic lab=DU1}
C {lab_pin.sym} 1290 -320 2 0 {name=p406 sig_type=std_logic lab=DU2}
C {lab_pin.sym} 1090 360 0 0 {name=p407 sig_type=std_logic lab=DL1}
C {lab_pin.sym} 1290 360 2 0 {name=p408 sig_type=std_logic lab=DL2}
C {chopper.sym} 1480 920 0 0 {name=xCHU ltg=0.5 linv=0.5 wptg=3 wntg=1 wpinv=3 wninv=1}
C {lab_pin.sym} 1230 800 0 0 {name=p409 sig_type=std_logic lab=DU1}
C {lab_pin.sym} 1230 820 0 0 {name=p410 sig_type=std_logic lab=DU2}
C {lab_pin.sym} 1460 800 2 0 {name=p411 sig_type=std_logic lab=SU1}
C {lab_pin.sym} 1460 820 2 0 {name=p412 sig_type=std_logic lab=SU2}
C {lab_pin.sym} 1340 710 0 0 {name=p413 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1360 710 2 0 {name=p414 sig_type=std_logic lab=CHOP}
C {lab_pin.sym} 1340 910 0 0 {name=p415 sig_type=std_logic lab=VSS}
C {chopper.sym} 1860 920 0 0 {name=xCHL ltg=0.5 linv=0.5 wptg=1 wntg=3 wpinv=3 wninv=1}
C {lab_pin.sym} 1610 800 0 0 {name=p416 sig_type=std_logic lab=DL1}
C {lab_pin.sym} 1610 820 0 0 {name=p417 sig_type=std_logic lab=DL2}
C {lab_pin.sym} 1840 800 2 0 {name=p418 sig_type=std_logic lab=SL1}
C {lab_pin.sym} 1840 820 2 0 {name=p419 sig_type=std_logic lab=SL2}
C {lab_pin.sym} 1720 710 0 0 {name=p420 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1740 710 2 0 {name=p421 sig_type=std_logic lab=CHOP}
C {lab_pin.sym} 1720 910 0 0 {name=p422 sig_type=std_logic lab=VSS}
C {iopin.sym} 1620 -1020 2 0 {name=p173 lab=CHOP}
C {lab_pin.sym} 1680 -1020 2 0 {name=p423 sig_type=std_logic lab=CHOP}
