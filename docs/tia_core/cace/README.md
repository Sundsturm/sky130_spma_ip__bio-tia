# tia_core: CACE results

`scripts/characterize.py` writes this file. Do not edit it.

- Limits met: **10 of 13**
- PDK: sky130B, ngspice, PDK combined models
- Layout and post-layout results: TBA

`info` shows that the proposal has no limit for the value.

## Typical values

Condition: corner tt, 27 °C, VDD = 3.3 V, schematic. Use these values to compare the cell with other designs.

`rfsel`: RF code: 0..3 = 25k, 100k, 350k, 1M.

| Test | Value | Unit | rfsel=0 | rfsel=1 | rfsel=2 | rfsel=3 |
| --- | --- | --- | --- | --- | --- | --- |
| `loop_gain` | Open-loop DC gain | dB | 122.2 | 122.2 | 122.2 | 122.2 |
| `loop_gain` | Loop unity-gain frequency | kHz | 369.4 | 265.8 | 167.4 | 64.92 |
| `loop_gain` | Phase margin | ° | 58.72 | 68.74 | 76.77 | 64.17 |
| `transimp` | Transimpedance per side | kΩ | 29.48 | 104.4 | 354.1 | 1003 |
| `transimp` | -3 dB bandwidth | kHz | 184.1 | 67.28 | 33.01 | 42.48 |
| `transimp` | Equivalent noise bandwidth | kHz | 239.4 | 94.95 | 46.71 | 49.35 |
| `transimp` | Attenuation at 25 kHz | dB | 0.07542 | 0.5549 | 1.959 | 1.032 |
| `noise` | Input-referred current noise, rms, 0.5-20 Hz | pA | 56.82 | 16.08 | 4.774 | 1.715 |
| `noise` | Signal-to-noise ratio | dB | 109.4 | 109.4 | 109.3 | 109.2 |
| `noise` | Dynamic range | dB | 112.4 | 112.4 | 112.3 | 112.2 |
| `dc_op` | Raw offset without mismatch | mV | 1.843e-11 | 1.843e-11 | 1.843e-11 | 1.843e-11 |
| `dc_op` | Supply current | uA | 148.7 | 148.7 | 148.7 | 148.7 |
| `dc_op` | Static power of the core | uW | 490.6 | 490.6 | 490.6 | 490.6 |
| `dc_op` | Output common-mode error | mV | -7.371 | -7.371 | -7.371 | -7.371 |
| `dc_op` | Voltage at the bias pin | V | 1.421 | 1.421 | 1.421 | 1.421 |
| `swing` | Differential output swing, peak-to-peak | V | 5.061 | 6.556 | 6.572 | 6.572 |
| `thd` | Total harmonic distortion | % | 1.066 | 0.2853 | 0.08283 | 0.02912 |
| `thd` | Differential output amplitude, peak-to-peak | V | 3.217 | 2.904 | 2.828 | 2.808 |
| `cmfb_tran` | Output common-mode error after 3 ms | mV | -7.396 | -7.396 | -7.396 | -7.396 |
| `cmfb_tran` | Common-mode ripple | mV | 1.052 | 1.052 | 1.052 | 1.052 |
| `cmfb_tran` | Start-up time to 20 mV | us | 1041 | 1041 | 1041 | 1041 |
| `cmfb_tran` | Supply current | uA | 148.7 | 148.7 | 148.7 | 148.7 |
| `tran_small` | Delay | ns | 898.4 | 2004 | 3984 | 4550 |
| `tran_small` | Rise time 10-90 % | ns | 1894 | 5186 | 1.057e+04 | 8053 |
| `tran_small` | Overshoot | % | 8.301e-10 | 4.204e-09 | 5.842e-09 | 0.2761 |
| `tran_small` | Settling time 1 % | ns | 4103 | 1.112e+04 | 2.255e+04 | 1.404e+04 |
| `tran_large` | Positive slew rate | V/s | 1.429e+06 | 7.747e+05 | 3.772e+05 | 3.331e+05 |
| `tran_large` | Negative slew rate | V/s | 1.429e+06 | 7.747e+05 | 3.772e+05 | 3.331e+05 |
| `tran_large` | Rise time 10-90 % | ns | 1383 | 4723 | 1.031e+04 | 7982 |
| `tran_large` | Fall time 90-10 % | ns | 1383 | 4723 | 1.031e+04 | 7982 |
| `gain_tc` | Tempco per °C | ppm | 201.1 | 55.91 | 15.97 | 5.098 |
| `gain_tc` | Mean transimpedance per side | kΩ | 29.48 | 104.4 | 354.1 | 1003 |
| `icmr` | Lower limit | V | 1.319 | 1.319 | 1.319 | 1.319 |
| `icmr` | Upper limit | V | 2.047 | 2.047 | 2.047 | 2.047 |
| `icmr` | Margin around VDD/2 | mV | 331.2 | 331.2 | 331.2 | 331.2 |

## Results

Typ is the value at the typical condition. If the test uses more than one code, Typ is the range of the codes.
For a mismatch test (`mc`), Typ is the mean of the runs.

| Test | Value | Unit | Limit | Min | Typ | Max | Points | Profile | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `loop_gain` | Open-loop DC gain | dB | ≥ 75 | 103.4 | 122.2 | 129.8 | 180 | pvt | pass |
| `loop_gain` | Loop unity-gain frequency | kHz | – | 57.64 | 64.92 to 369.4 | 438.6 | 180 | pvt | info |
| `loop_gain` | Phase margin | ° | ≥ 50 | 54.97 | 58.72 to 76.77 | 78.98 | 180 | pvt | pass |
| `code_map` | Phase margin | ° | – | 17.86 | 17.86 to 82.67 | 82.67 | 16 | pvt | info |
| `transimp` | Transimpedance per side | kΩ | – | 27.6 | 29.48 to 1003 | 1008 | 180 | pvt | info |
| `transimp` | -3 dB bandwidth | kHz | ≥ 2.27 to ≤ 250 | 31.91 | 33.01 to 184.1 | 198.5 | 180 | pvt | pass |
| `transimp` | Equivalent noise bandwidth | kHz | ≥ 4 to ≤ 393 | 46.25 | 46.71 to 239.4 | 254.1 | 180 | pvt | pass |
| `transimp` | Attenuation at 25 kHz | dB | – | 0.05986 | 0.07542 to 1.959 | 2.073 | 180 | pvt | info |
| `noise` | Input-referred current noise, rms, 0.5-20 Hz | pA | ≤ 30 | 1.532 | 1.715 to 56.82 | 63.36 | 180 | pvt | **FAIL** (45 of 180) |
| `noise` | Signal-to-noise ratio | dB | ≥ 70 | 108.4 | 109.2 to 109.4 | 110.4 | 180 | pvt | pass |
| `noise` | Dynamic range | dB | ≥ 100 | 111.5 | 112.2 to 112.4 | 113.4 | 180 | pvt | pass |
| `dc_op` | Raw offset without mismatch | mV | – | -1.203e-09 | 1.843e-11 | 1.209e-09 | 45 | pvt | info |
| `dc_op` | Supply current | uA | – | 136.6 | 148.7 | 158.6 | 45 | pvt | info |
| `dc_op` | Static power of the core | uW | ≤ 1500 | 409.9 | 490.6 | 571 | 45 | pvt | pass |
| `dc_op` | Output common-mode error | mV | – | -13.71 | -7.371 | 3.04 | 45 | pvt | info |
| `dc_op` | Voltage at the bias pin | V | – | 1.322 | 1.421 | 1.524 | 45 | pvt | info |
| `swing` | Differential output swing, peak-to-peak | V | ≥ 2.4 | 1.081 | 5.061 to 6.572 | 7.18 | 180 | pvt | **FAIL** (10 of 180) |
| `thd` | Total harmonic distortion | % | ≤ 2 | 0.001957 | 0.02912 to 1.066 | 2.705 | 180 | pvt | **FAIL** (4 of 180) |
| `thd` | Differential output amplitude, peak-to-peak | V | – | 2.804 | 2.808 to 3.217 | 3.356 | 180 | pvt | info |
| `cmfb_tran` | Output common-mode error after 3 ms | mV | ≥ -50 to ≤ 50 | -13.8 | -7.396 | 3.171 | 45 | pvt | pass |
| `cmfb_tran` | Common-mode ripple | mV | – | 0.4116 | 1.052 | 2.575 | 45 | pvt | info |
| `cmfb_tran` | Start-up time to 20 mV | us | – | 680.2 | 1041 | 1240 | 45 | pvt | info |
| `cmfb_tran` | Supply current | uA | ≥ 80 to ≤ 300 | 136.6 | 148.7 | 158.6 | 45 | pvt | pass |
| `tran_small` | Delay | ns | – | 828.4 | 898.4 to 4550 | 4748 | 180 | pvt | info |
| `tran_small` | Rise time 10-90 % | ns | – | 1740 | 1894 to 1.057e+04 | 1.093e+04 | 180 | pvt | info |
| `tran_small` | Overshoot | % | – | 0 | 8.301e-10 to 0.2761 | 1.033 | 180 | pvt | info |
| `tran_small` | Settling time 1 % | ns | – | 3635 | 4103 to 2.255e+04 | 2.329e+04 | 180 | pvt | info |
| `tran_large` | Positive slew rate | V/s | – | 3.241e+05 | 3.331e+05 to 1.429e+06 | 1.446e+06 | 180 | pvt | info |
| `tran_large` | Negative slew rate | V/s | – | 3.241e+05 | 3.331e+05 to 1.429e+06 | 1.446e+06 | 180 | pvt | info |
| `tran_large` | Rise time 10-90 % | ns | – | 1369 | 1383 to 1.031e+04 | 1.053e+04 | 180 | pvt | info |
| `tran_large` | Fall time 90-10 % | ns | – | 1369 | 1383 to 1.031e+04 | 1.053e+04 | 180 | pvt | info |
| `gain_tc` | Tempco per °C | ppm | – | -425.6 | 5.098 to 201.1 | 303.1 | 180 | pvt | info |
| `gain_tc` | Mean transimpedance per side | kΩ | – | 27.6 | 29.48 to 1003 | 1008 | 180 | pvt | info |
| `icmr` | Lower limit | V | – | 1.191 | 1.319 | 1.515 | 45 | pvt | info |
| `icmr` | Upper limit | V | – | 1.569 | 2.047 | 2.517 | 45 | pvt | info |
| `icmr` | Margin around VDD/2 | mV | ≥ 0 | 68.55 | 331.2 | 482.8 | 45 | pvt | pass |
| `mc_cmrr` | CMRR at 10 Hz | dB | – | 75.81 | 88.74 | 132.5 | 200 | mc | info |
| `mc_cmrr` | CMRR at 1 kHz | dB | – | 74.44 | 86.91 | 121.7 | 200 | mc | info |
| `mc_cmrr` | CMRR at 100 kHz | dB | – | 32.89 | 47.73 | 72.59 | 200 | mc | info |
| `mc_psrr` | PSRR at 10 Hz | dB | – | 80.52 | 93.98 | 130.7 | 200 | mc | info |
| `mc_psrr` | PSRR at 1 kHz | dB | – | 79.18 | 92.27 | 117.6 | 200 | mc | info |
| `mc_psrr` | PSRR at 100 kHz | dB | – | 39.21 | 54.37 | 89.48 | 200 | mc | info |
| `mc_offset` | Raw offset | mV | – | -3.305 | 0.05538 | 3.829 | 200 | mc | info |

## Worst case of each limit

| Value | Worst | Unit | Condition |
| --- | --- | --- | --- |
| Open-loop DC gain (minimum) | 103.4 | dB | corner sf, cpd 7.5e-11, rfsel 0, temperature 85, vdd 3.0 |
| Phase margin (minimum) | 54.97 | ° | corner ss, cpd 7.5e-11, rfsel 0, temperature 85, vdd 3.0 |
| -3 dB bandwidth (minimum) | 31.91 | kHz | corner ss, rfsel 2, temperature -40, vdd 3.0 |
| -3 dB bandwidth (maximum) | 198.5 | kHz | corner ff, rfsel 0, temperature 85, vdd 3.6 |
| Equivalent noise bandwidth (minimum) | 46.25 | kHz | corner ss, rfsel 2, temperature -40, vdd 3.0 |
| Equivalent noise bandwidth (maximum) | 254.1 | kHz | corner ff, rfsel 0, temperature -40, vdd 3.6 |
| Input-referred current noise, rms, 0.5-20 Hz (maximum) | 63.36 | pA | corner ff, rfsel 0, temperature 85, vdd 3.6 |
| Signal-to-noise ratio (minimum) | 108.4 | dB | corner sf, rfsel 3, temperature 85, vdd 3.6 |
| Dynamic range (minimum) | 111.5 | dB | corner sf, rfsel 3, temperature 85, vdd 3.6 |
| Static power of the core (maximum) | 571 | uW | corner ff, temperature 85, vdd 3.6 |
| Differential output swing, peak-to-peak (minimum) | 1.081 | V | corner ss, rfsel 0, temperature -40, vdd 3.0 |
| Total harmonic distortion (maximum) | 2.705 | % | corner ss, rfsel 0, temperature -40, vdd 3.0, vpp 2.8 |
| Output common-mode error after 3 ms (minimum) | -13.8 | mV | corner fs, fchop 25000.0, temperature 85, vdd 3.6 |
| Output common-mode error after 3 ms (maximum) | 3.171 | mV | corner sf, fchop 25000.0, temperature -40, vdd 3.0 |
| Supply current (minimum) | 136.6 | uA | corner ss, fchop 25000.0, temperature -40, vdd 3.0 |
| Supply current (maximum) | 158.6 | uA | corner ff, fchop 25000.0, temperature 85, vdd 3.6 |
| Margin around VDD/2 (minimum) | 68.55 | mV | corner sf, temperature -40, vdd 3.0 |

## Results for each code

Each cell gives the minimum and the maximum over the conditions.

| Value | Unit | rfsel=0 | rfsel=1 | rfsel=2 | rfsel=3 |
| --- | --- | --- | --- | --- | --- |
| Open-loop DC gain | dB | 103.4 to 129.8 | 103.4 to 129.8 | 103.4 to 129.8 | 103.4 to 129.8 |
| Loop unity-gain frequency | kHz | 323.3 to 438.6 | 232.3 to 318.6 | 146 to 201.4 | 57.64 to 76.47 |
| Phase margin | ° | 54.97 to 62.64 | 63.49 to 72.38 | 74.54 to 78.98 | 61.48 to 67.62 |
| Transimpedance per side | kΩ | 27.6 to 33.87 | 102.5 to 108.8 | 352.2 to 358.5 | 1001 to 1008 |
| -3 dB bandwidth | kHz | 146 to 198.5 | 61.72 to 69.47 | 31.91 to 33.56 | 41.11 to 43.3 |
| Equivalent noise bandwidth | kHz | 216.2 to 254.1 | 92.66 to 96.54 | 46.25 to 46.99 | 49.15 to 49.51 |
| Attenuation at 25 kHz | dB | 0.05986 to 0.1297 | 0.5172 to 0.662 | 1.902 to 2.073 | 0.8779 to 1.211 |
| Input-referred current noise, rms, 0.5-20 Hz | pA | 44.69 to 63.36 | 13.94 to 17.6 | 4.246 to 5.204 | 1.532 to 1.868 |
| Signal-to-noise ratio | dB | 108.7 to 110.4 | 108.7 to 110.3 | 108.6 to 110.3 | 108.4 to 110.1 |
| Dynamic range | dB | 111.7 to 113.4 | 111.7 to 113.4 | 111.6 to 113.3 | 111.5 to 113.1 |
| Differential output swing, peak-to-peak | V | 1.081 to 7.12 | 5.931 to 7.167 | 5.956 to 7.177 | 5.958 to 7.18 |
| Total harmonic distortion | % | 0.1431 to 2.705 | 0.02262 to 0.8052 | 0.005752 to 0.2408 | 0.001957 to 0.08532 |
| Differential output amplitude, peak-to-peak | V | 3.1 to 3.356 | 2.873 to 2.94 | 2.819 to 2.838 | 2.804 to 2.811 |
| Delay | ns | 828.4 to 979.3 | 1943 to 2063 | 3906 to 4066 | 4327 to 4748 |
| Rise time 10-90 % | ns | 1740 to 2388 | 5019 to 5638 | 1.039e+04 to 1.093e+04 | 7897 to 8350 |
| Overshoot | % | 4.492e-10 to 3.778e-09 | 0 to 1.131e-08 | 1.28e-09 to 1.456e-08 | 0.0005873 to 1.033 |
| Settling time 1 % | ns | 3635 to 5265 | 1.075e+04 to 1.210e+04 | 2.217e+04 to 2.329e+04 | 1.294e+04 to 1.801e+04 |
| Positive slew rate | V/s | 1.410e+06 to 1.446e+06 | 7.495e+05 to 8.046e+05 | 3.703e+05 to 3.859e+05 | 3.241e+05 to 3.446e+05 |
| Negative slew rate | V/s | 1.410e+06 to 1.446e+06 | 7.495e+05 to 8.046e+05 | 3.703e+05 to 3.859e+05 | 3.241e+05 to 3.446e+05 |
| Rise time 10-90 % | ns | 1369 to 1399 | 4620 to 4857 | 1.012e+04 to 1.053e+04 | 7808 to 8299 |
| Fall time 90-10 % | ns | 1369 to 1399 | 4620 to 4857 | 1.012e+04 to 1.053e+04 | 7808 to 8299 |
| Tempco per °C | ppm | -425.6 to 303.1 | -138.3 to 86.28 | -41.16 to 26.62 | -13.27 to 10.77 |
| Mean transimpedance per side | kΩ | 27.6 to 33.76 | 102.5 to 108.7 | 352.2 to 358.5 | 1001 to 1008 |

| Value | Unit | rfsel=0 cfsel=0 | rfsel=1 cfsel=0 | rfsel=2 cfsel=0 | rfsel=3 cfsel=0 | rfsel=0 cfsel=1 | rfsel=1 cfsel=1 | rfsel=2 cfsel=1 | rfsel=3 cfsel=1 | rfsel=0 cfsel=2 | rfsel=1 cfsel=2 | rfsel=2 cfsel=2 | rfsel=3 cfsel=2 | rfsel=0 cfsel=3 | rfsel=1 cfsel=3 | rfsel=2 cfsel=3 | rfsel=3 cfsel=3 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Phase margin | ° | 17.86 | 26.93 | 44.35 | 64.17 | 38.79 | 60.22 | 76.77 | 82.67 | 51.02 | 68.74 | 76.43 | 78.67 | 58.72 | 71.08 | 75.29 | 76.46 |

## Mismatch

| Value | Unit | Runs | Mean | Sigma | Min | Max |
| --- | --- | --- | --- | --- | --- | --- |
| CMRR at 10 Hz | dB | 200 | 88.74 | 9.094 | 75.81 | 132.5 |
| CMRR at 1 kHz | dB | 200 | 86.91 | 7.96 | 74.44 | 121.7 |
| CMRR at 100 kHz | dB | 200 | 47.73 | 7.479 | 32.89 | 72.59 |
| PSRR at 10 Hz | dB | 200 | 93.98 | 9.171 | 80.52 | 130.7 |
| PSRR at 1 kHz | dB | 200 | 92.27 | 8.248 | 79.18 | 117.6 |
| PSRR at 100 kHz | dB | 200 | 54.37 | 7.872 | 39.21 | 89.48 |
| Raw offset | mV | 200 | 0.05538 | 1.321 | -3.305 | 3.829 |

## Tests

- `loop_gain`: Loop gain with CPD = 75 pF; paired RF/CF codes. Run `RUN_2026-12-27_08-05-52`, schematic.
- `code_map`: Information: phase margin of every RF/CF pair, CPD = 75 pF, typical corner. Run `RUN_2026-12-27_08-05-52`, schematic.
- `transimp`: Differential AC current input; RF_EFF is half of the differential gain. Run `RUN_2026-12-27_08-05-52`, schematic.
- `noise`: Input current noise 0.5-20 Hz, no chopper; SNR and DR at 2.8 Vpp. Run `RUN_2026-12-27_09-59-12`, schematic.
- `dc_op`: Zero input current. Run `RUN_2026-12-27_10-14-43`, schematic.
- `swing`: Differential swing at 1 dB gain compression. Run `RUN_2026-12-27_08-05-52`, schematic.
- `thd`: 20 Hz sine, 2.8 Vpp differential, ideal CMFB. Run `RUN_2026-12-27_08-05-52`, schematic.
- `cmfb_tran`: Power-up with the real switched-capacitor CMFB and non-overlapping 25 kHz clocks. Run `RUN_2026-12-27_08-05-52`, schematic.
- `tran_small`: Information: 100 mV differential step. Run `RUN_2026-12-27_08-05-52`, schematic.
- `tran_large`: Information: 2.4 V differential step. Run `RUN_2026-12-27_08-05-52`, schematic.
- `gain_tc`: Information: slope over 10 °C around each temperature. Run `RUN_2026-12-27_10-29-46`, schematic.
- `icmr`: Range of VCM that the output follows within 20 mV; MARGIN is the distance from VDD/2. Run `RUN_2026-12-27_08-05-52`, schematic.
- `mc_cmrr`: Information: VCM to differential output; zero mismatch gives an infinite result. Run `RUN_2026-12-27_09-31-00`, schematic.
- `mc_psrr`: Information: VDD to differential output; zero mismatch gives an infinite result. Run `RUN_2026-12-27_09-31-00`, schematic.
- `mc_offset`: Information: the chopper is not in the core yet. Run `RUN_2026-12-27_09-31-00`, schematic.

## Plots

![Loop gain](img/loop_gain_A_OL_vs_temperature.png)

![Loop gain](img/loop_gain_PM_vs_rfsel.png)

![Loop gain](img/loop_gain_PM_vs_temperature.png)

![Stability of all 16 codes](img/code_map_PM_ALL_vs_rfsel.png)

![Transimpedance](img/transimp_F3DB_vs_temperature.png)

![Transimpedance](img/transimp_RF_EFF_vs_temperature.png)

![Noise](img/noise_IRN_vs_temperature.png)

![Operating point](img/dc_op_IDD_vs_temperature.png)

![Output swing](img/swing_SWING_vs_vdd.png)

![Total harmonic distortion](img/thd_THD_vs_rfsel.png)
