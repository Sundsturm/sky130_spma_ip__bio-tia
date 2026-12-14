v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N 70 290 90 290 {lab=IN}
N 70 170 70 290 {lab=IN}
N 70 170 90 170 {lab=IN}
N 150 290 170 290 {lab=#net1}
N 170 170 170 290 {lab=#net1}
N 150 170 170 170 {lab=#net1}
N 70 800 90 800 {lab=IN}
N 70 680 70 800 {lab=IN}
N 70 680 90 680 {lab=IN}
N 150 800 170 800 {lab=#net2}
N 170 680 170 800 {lab=#net2}
N 150 680 170 680 {lab=#net2}
N 70 550 70 680 {lab=IN}
N 70 550 90 550 {lab=IN}
N 170 420 170 680 {lab=#net2}
N 150 420 170 420 {lab=#net2}
N 150 550 170 550 {lab=#net2}
N 70 420 70 550 {lab=IN}
N 70 420 90 420 {lab=IN}
N 70 50 70 170 {lab=IN}
N 170 170 230 170 {lab=#net1}
N 150 50 400 50 {lab=OUT}
N 310 170 340 170 {lab=OUT}
N 340 50 340 170 {lab=OUT}
N 70 290 70 420 {lab=IN}
N 170 420 220 420 {lab=#net2}
N 300 420 340 420 {lab=OUT}
N 340 170 340 420 {lab=OUT}
N 0 50 90 50 {lab=IN}
N 250 340 250 370 {lab=S2}
N 220 340 250 340 {lab=S2}
N 260 90 260 120 {lab=S1}
N 230 90 260 90 {lab=S1}
N 280 90 280 120 {lab=AVDD}
N 280 90 300 90 {lab=AVDD}
N 270 340 270 370 {lab=AVDD}
N 270 340 290 340 {lab=AVDD}
N 300 90 350 90 {lab=AVDD}
N 280 220 280 250 {lab=AVSS}
N 280 250 350 250 {lab=AVSS}
N 260 220 260 270 {lab=NS1}
N 260 270 280 270 {lab=NS1}
N 270 470 270 500 {lab=AVSS}
N 270 500 350 500 {lab=AVSS}
N 250 470 250 520 {lab=NS2}
N 250 520 270 520 {lab=NS2}
N 290 340 350 340 {lab=AVDD}
N 320 550 320 570 {lab=AVDD}
N 320 550 520 550 {lab=AVDD}
N 520 550 520 570 {lab=AVDD}
N 320 710 320 730 {lab=AVSS}
N 320 730 520 730 {lab=AVSS}
N 520 710 520 730 {lab=AVSS}
N 260 550 320 550 {lab=AVDD}
N 260 730 320 730 {lab=AVSS}
N 240 640 260 640 {lab=S1}
N 440 640 460 640 {lab=S2}
N 380 640 390 640 {lab=NS1}
N 390 600 390 640 {lab=NS1}
N 390 600 400 600 {lab=NS1}
N 580 640 600 640 {lab=NS2}
C {sky130_fd_pr/cap_mim_m3_1.sym} 120 50 3 0 {name=C1 model=cap_mim_m3_1 W=\{WL\} L=\{WL\} MF=1 spiceprefix=X}
C {tg.sym} 280 290 0 0 {name=x1 l=0.5u wp=3u wn=1u mp=1 mn=1}
C {tg.sym} 270 540 0 0 {name=x2 l=0.5u wp=3u wn=1u mp=1 mn=1}
C {ipin.sym} 0 50 0 0 {name=p1 lab=IN}
C {opin.sym} 400 50 0 0 {name=p2 lab=OUT}
C {ipin.sym} 230 90 0 0 {name=p3 lab=S1}
C {ipin.sym} 220 340 0 0 {name=p4 lab=S2}
C {sky130_fd_pr/cap_mim_m3_1.sym} 120 170 3 0 {name=C2 model=cap_mim_m3_1 W=\{WL\} L=\{WL\} MF=1 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} 120 290 3 0 {name=C3 model=cap_mim_m3_1 W=\{WL\} L=\{WL\} MF=1 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} 120 420 3 0 {name=C4 model=cap_mim_m3_1 W=\{WL\} L=\{WL\} MF=1 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} 120 550 3 0 {name=C5 model=cap_mim_m3_1 W=\{WL\} L=\{WL\} MF=1 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} 120 680 3 0 {name=C6 model=cap_mim_m3_1 W=\{WL\} L=\{WL\} MF=1 spiceprefix=X}
C {sky130_fd_pr/cap_mim_m3_1.sym} 120 800 3 0 {name=C7 model=cap_mim_m3_1 W=\{WL\} L=\{WL\} MF=1 spiceprefix=X}
C {ipin.sym} 350 90 2 0 {name=p5 lab=AVDD}
C {ipin.sym} 350 250 2 0 {name=p6 lab=AVSS}
C {lab_pin.sym} 280 270 2 0 {name=p7 sig_type=std_logic lab=NS1}
C {lab_pin.sym} 270 520 2 0 {name=p8 sig_type=std_logic lab=NS2}
C {lab_pin.sym} 350 500 2 0 {name=p9 sig_type=std_logic lab=AVSS}
C {lab_pin.sym} 350 340 2 0 {name=p10 sig_type=std_logic lab=AVDD}
C {inv.sym} 330 670 0 0 {name=x3 l=0.5u wp=3u wn=1u mp=1 mn=1}
C {inv.sym} 530 670 0 0 {name=x4 l=0.5u wp=3u wn=1u mp=1 mn=1}
C {lab_pin.sym} 260 730 0 0 {name=p11 sig_type=std_logic lab=AVSS}
C {lab_pin.sym} 260 550 0 0 {name=p12 sig_type=std_logic lab=AVDD}
C {lab_pin.sym} 240 640 0 0 {name=p13 sig_type=std_logic lab=S1}
C {lab_pin.sym} 440 640 0 0 {name=p14 sig_type=std_logic lab=S2}
C {lab_pin.sym} 400 600 2 0 {name=p15 sig_type=std_logic lab=NS1}
C {lab_pin.sym} 600 640 2 0 {name=p16 sig_type=std_logic lab=NS2}
