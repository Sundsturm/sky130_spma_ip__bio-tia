# tia_core_ct: Bode plots

`scripts/characterize.py --bode` writes this file. Do not edit it.

The testbench is [`testbenches/xschem/tb_tia_core_ct_bode.sch`](../../../testbenches/xschem/tb_tia_core_ct_bode.sch). R_F and C_F are ideal parts. Condition: tt, 3.3 V, 27 °C, C_PD = 75 pF, C_L = 30 pF.

The plots show the loop gain in dB and the loop phase in degrees. ngspice made the plots.
The phase margin is 180° plus the phase at the frequency where the gain is 0 dB.

| RF_SEL | R_F | CF_SEL | C_F | Pair in use | Unity-gain frequency (kHz) | Phase margin, ideal R and C (°) | Phase margin, real banks (°) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 00 | 25k | 00 | 5p |  | 269 | 17.3 | 17.9 |
| 00 | 25k | 01 | 15p |  | 283 | 37.2 | 38.9 |
| 00 | 25k | 10 | 25p |  | 318 | 52.3 | 51.1 |
| 00 | 25k | 11 | 35p | yes | 367 | 61.7 | 58.8 |
| 01 | 100k | 00 | 5p |  | 142 | 26.5 | 27.0 |
| 01 | 100k | 01 | 15p |  | 187 | 60.7 | 60.3 |
| 01 | 100k | 10 | 25p | yes | 263 | 73.8 | 68.8 |
| 01 | 100k | 11 | 35p |  | 340 | 77.1 | 71.2 |
| 10 | 350k | 00 | 5p |  | 85 | 44.2 | 44.4 |
| 10 | 350k | 01 | 15p | yes | 167 | 78.3 | 76.8 |
| 10 | 350k | 10 | 25p |  | 258 | 82.1 | 76.5 |
| 10 | 350k | 11 | 35p |  | 339 | 81.5 | 75.4 |
| 11 | 1M | 00 | 5p | yes | 65 | 64.1 | 64.2 |
| 11 | 1M | 01 | 15p |  | 165 | 84.3 | 82.7 |
| 11 | 1M | 10 | 25p |  | 258 | 84.3 | 78.8 |
| 11 | 1M | 11 | 35p |  | 340 | 82.6 | 76.6 |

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
