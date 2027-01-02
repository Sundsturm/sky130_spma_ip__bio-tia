# tia_core_ct_lp: Bode plots

`scripts/characterize.py --bode` writes this file. Do not edit it.

The testbench is [`testbenches/xschem/tb_tia_core_ct_lp_bode.sch`](../../../testbenches/xschem/tb_tia_core_ct_lp_bode.sch). R_F and C_F are ideal parts. Condition: tt, 3.3 V, 27 °C, C_PD = 75 pF, C_L = 30 pF.

The plots show the loop gain in dB and the loop phase in degrees. ngspice made the plots.
The phase margin is 180° plus the phase at the frequency where the gain is 0 dB.

| RF_SEL | R_F | CF_SEL | C_F | Pair in use | Unity-gain frequency (kHz) | Phase margin, ideal R and C (°) | Phase margin, real banks (°) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 00 | 25k | 00 | 5p |  | 209 | 20.7 | 20.7 |
| 00 | 25k | 01 | 15p |  | 214 | 35.7 | 37.0 |
| 00 | 25k | 10 | 25p |  | 229 | 48.1 | 48.8 |
| 00 | 25k | 11 | 35p | yes | 251 | 57.3 | 57.2 |
| 01 | 100k | 00 | 5p |  | 111 | 25.0 | 25.3 |
| 01 | 100k | 01 | 15p |  | 133 | 55.0 | 55.1 |
| 01 | 100k | 10 | 25p | yes | 174 | 70.8 | 68.2 |
| 01 | 100k | 11 | 35p |  | 221 | 76.4 | 72.9 |
| 10 | 350k | 00 | 5p |  | 65 | 38.3 | 38.5 |
| 10 | 350k | 01 | 15p | yes | 110 | 75.6 | 74.8 |
| 10 | 350k | 10 | 25p |  | 167 | 82.6 | 79.1 |
| 10 | 350k | 11 | 35p |  | 220 | 83.0 | 79.1 |
| 11 | 1M | 00 | 5p | yes | 46 | 56.8 | 56.8 |
| 11 | 1M | 01 | 15p |  | 107 | 84.4 | 83.4 |
| 11 | 1M | 10 | 25p |  | 167 | 86.1 | 82.4 |
| 11 | 1M | 11 | 35p |  | 221 | 84.7 | 80.8 |

## Plots

### RF_SEL=00 (25k), CF_SEL=11 (35p): pair in use

![Loop gain and phase](img/bode_R25k_C35p.svg)

### RF_SEL=01 (100k), CF_SEL=10 (25p): pair in use

![Loop gain and phase](img/bode_R100k_C25p.svg)

### RF_SEL=10 (350k), CF_SEL=01 (15p): pair in use

![Loop gain and phase](img/bode_R350k_C15p.svg)

### RF_SEL=11 (1M), CF_SEL=00 (5p): pair in use

![Loop gain and phase](img/bode_R1M_C5p.svg)

### RF_SEL=00 (25k), CF_SEL=00 (5p)

![Loop gain and phase](img/bode_R25k_C5p.svg)

### RF_SEL=00 (25k), CF_SEL=01 (15p)

![Loop gain and phase](img/bode_R25k_C15p.svg)

### RF_SEL=00 (25k), CF_SEL=10 (25p)

![Loop gain and phase](img/bode_R25k_C25p.svg)

### RF_SEL=01 (100k), CF_SEL=00 (5p)

![Loop gain and phase](img/bode_R100k_C5p.svg)

### RF_SEL=01 (100k), CF_SEL=01 (15p)

![Loop gain and phase](img/bode_R100k_C15p.svg)

### RF_SEL=01 (100k), CF_SEL=11 (35p)

![Loop gain and phase](img/bode_R100k_C35p.svg)

### RF_SEL=10 (350k), CF_SEL=00 (5p)

![Loop gain and phase](img/bode_R350k_C5p.svg)

### RF_SEL=10 (350k), CF_SEL=10 (25p)

![Loop gain and phase](img/bode_R350k_C25p.svg)

### RF_SEL=10 (350k), CF_SEL=11 (35p)

![Loop gain and phase](img/bode_R350k_C35p.svg)

### RF_SEL=11 (1M), CF_SEL=01 (15p)

![Loop gain and phase](img/bode_R1M_C15p.svg)

### RF_SEL=11 (1M), CF_SEL=10 (25p)

![Loop gain and phase](img/bode_R1M_C25p.svg)

### RF_SEL=11 (1M), CF_SEL=11 (35p)

![Loop gain and phase](img/bode_R1M_C35p.svg)
