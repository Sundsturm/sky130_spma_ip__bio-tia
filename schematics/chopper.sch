v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
F {}
E {}
N -0 -70 20 -70 {lab=OUT2}
N 20 -70 20 50 {lab=OUT2}
N 170 120 190 120 {lab=OUT2}
N 190 50 190 120 {lab=OUT2}
N 20 50 190 50 {lab=OUT2}
N 190 120 210 120 {lab=OUT2}
N 170 -70 190 -70 {lab=OUT1}
N 190 -70 210 -70 {lab=OUT1}
N 0 120 30 120 {lab=OUT1}
N 30 -0 30 120 {lab=OUT1}
N 30 -0 190 -0 {lab=OUT1}
N 190 -70 190 -0 {lab=OUT1}
N -50 -20 -50 -0 {lab=NCHOP}
N -120 -0 -50 -0 {lab=NCHOP}
N -120 -0 -120 190 {lab=NCHOP}
N -120 190 -50 190 {lab=NCHOP}
N -50 170 -50 190 {lab=NCHOP}
N -140 190 -120 190 {lab=NCHOP}
N 120 -20 120 10 {lab=CHOP}
N 40 10 120 10 {lab=CHOP}
N 40 10 40 190 {lab=CHOP}
N 40 190 120 190 {lab=CHOP}
N 120 170 120 190 {lab=CHOP}
N 20 190 40 190 {lab=CHOP}
N -50 50 -50 70 {lab=CHOP}
N -140 50 -50 50 {lab=CHOP}
N -140 -140 -140 50 {lab=CHOP}
N -140 -140 -50 -140 {lab=CHOP}
N -50 -140 -50 -120 {lab=CHOP}
N -160 -140 -140 -140 {lab=CHOP}
N -30 60 -30 70 {lab=AVDD}
N -30 60 140 60 {lab=AVDD}
N 140 60 140 70 {lab=AVDD}
N 10 -140 10 60 {lab=AVDD}
N -30 -20 -30 -10 {lab=AVSS}
N -30 -10 140 -10 {lab=AVSS}
N 140 -20 140 -10 {lab=AVSS}
N -30 170 -30 210 {lab=AVSS}
N -30 210 140 210 {lab=AVSS}
N 140 170 140 210 {lab=AVSS}
N 50 -10 50 210 {lab=AVSS}
N -140 210 -30 210 {lab=AVSS}
N -30 -160 -30 -120 {lab=AVDD}
N -30 -160 140 -160 {lab=AVDD}
N 140 -160 140 -120 {lab=AVDD}
N -160 -160 -30 -160 {lab=AVDD}
N -150 190 -140 190 {lab=NCHOP}
N -150 210 -140 210 {lab=AVSS}
N -160 190 -150 190 {lab=NCHOP}
N -160 210 -150 210 {lab=AVSS}
N 10 -160 10 -140 {lab=AVDD}
N -100 -70 -80 -70 {lab=IN1}
N -100 -150 -100 -70 {lab=IN1}
N -100 -150 70 -150 {lab=IN1}
N 70 -150 70 -70 {lab=IN1}
N 70 -70 90 -70 {lab=IN1}
N -160 -70 -100 -70 {lab=IN1}
N -100 120 -80 120 {lab=IN2}
N -100 120 -100 200 {lab=IN2}
N -100 200 60 200 {lab=IN2}
N 60 200 70 200 {lab=IN2}
N 70 120 70 200 {lab=IN2}
N 70 120 90 120 {lab=IN2}
N -160 200 -100 200 {lab=IN2}
N 140 -350 140 -160 {lab=AVDD}
N 0 -350 140 -350 {lab=AVDD}
N -130 -170 -130 210 {lab=AVSS}
N 40 -260 60 -260 {lab=NCHOP}
N -130 -180 -130 -170 {lab=AVSS}
N -130 -180 -20 -180 {lab=AVSS}
N -20 -190 -20 -180 {lab=AVSS}
N -20 -350 -20 -330 {lab=AVDD}
N -20 -350 -0 -350 {lab=AVDD}
N -160 -260 -80 -260 {lab=CHOP}
N 120 40 120 70 {lab=NCHOP}
N 60 40 120 40 {lab=NCHOP}
N 60 -140 60 40 {lab=NCHOP}
N 60 -140 120 -140 {lab=NCHOP}
N 120 -140 120 -120 {lab=NCHOP}
N 50 -140 60 -140 {lab=NCHOP}
C {tg.sym} -30 50 0 0 {name=x1 l=\{ltg\} wp=\{wptg\} wn=\{wntg\} mp=1 mn=1}
C {tg.sym} 140 50 0 0 {name=x2 l=\{ltg\} wp=\{wptg\} wn=\{wntg\} mp=1 mn=1}
C {tg.sym} -30 240 0 0 {name=x3 l=\{ltg\} wp=\{wptg\} wn=\{wntg\} mp=1 mn=1}
C {tg.sym} 140 240 0 0 {name=x4 l=\{ltg\} wp=\{wptg\} wn=\{wntg\} mp=1 mn=1}
C {inv.sym} -10 -230 0 0 {name=x5 l=\{linv\} wp=\{wpinv\} wn=\{wninv\} mp=1 mn=1}
C {lab_pin.sym} 60 -260 2 0 {name=p1 sig_type=std_logic lab=NCHOP}
C {ipin.sym} -160 -260 0 0 {name=p2 lab=CHOP}
C {lab_pin.sym} 20 190 0 0 {name=p3 sig_type=std_logic lab=CHOP}
C {lab_pin.sym} 50 -140 0 0 {name=p4 sig_type=std_logic lab=NCHOP}
C {lab_pin.sym} -160 -140 0 0 {name=p5 sig_type=std_logic lab=CHOP}
C {lab_pin.sym} -160 190 0 0 {name=p6 sig_type=std_logic lab=NCHOP}
C {ipin.sym} -160 -160 0 0 {name=p7 lab=AVDD}
C {ipin.sym} -160 210 0 0 {name=p8 lab=AVSS}
C {ipin.sym} -160 -70 0 0 {name=p9 lab=IN1}
C {ipin.sym} -160 200 0 0 {name=p10 lab=IN2}
C {opin.sym} 210 -70 0 0 {name=p11 lab=OUT1}
C {opin.sym} 210 120 0 0 {name=p12 lab=OUT2}
