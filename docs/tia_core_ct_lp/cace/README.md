# tia_core_ct_lp: CACE results

`scripts/characterize.py` writes this file. Do not edit it.

- Limits met: **17 of 24**
- PDK: sky130B, ngspice, PDK combined models
- Layout and post-layout results: TBA

`info` shows that the proposal has no limit for the value.

## Typical values

Condition: corner tt, 27 °C, VDD = 3.3 V, schematic. Use these values to compare the cell with other designs.

`rfsel`: RF code: 0..3 = 25k, 100k, 350k, 1M.

| Test | Value | Unit | rfsel=0 | rfsel=1 | rfsel=2 | rfsel=3 |
| --- | --- | --- | --- | --- | --- | --- |
| `loop_gain` | Open-loop DC gain | dB | 98.85 | 98.85 | 98.85 | 98.85 |
| `loop_gain` | Loop unity-gain frequency | kHz | 233.5 | 171.6 | 105.3 | 41.14 |
| `loop_gain` | Phase margin | ° | 65.12 | 77.43 | 85.25 | 61.6 |
| `transimp` | Transimpedance per side | kΩ | 26.09 | 104.4 | 354.1 | 1003 |
| `transimp` | -3 dB bandwidth | kHz | 188.3 | 69.6 | 34.68 | 39.73 |
| `transimp` | Equivalent noise bandwidth | kHz | 238 | 90.39 | 44.86 | 45.34 |
| `transimp` | Attenuation at 25 kHz | dB | -0.001225 | 0.4122 | 1.714 | 0.4238 |
| `noise` | Input-referred current noise, rms, 0.5-20 Hz | pA | 104.2 | 26.06 | 7.703 | 2.738 |
| `noise` | Signal-to-noise ratio | dB | 105.2 | 105.2 | 105.2 | 105.1 |
| `noise` | Dynamic range | dB | 108.2 | 108.2 | 108.2 | 108.1 |
| `noise_chop` | Input-referred current noise with chopping, rms, 0.5-20 Hz | pA | 8.89 | 2.468 | 0.9218 | 0.4578 |
| `noise_chop` | Part from the chopped devices | pA | 6.05 | 1.514 | 0.4467 | 0.1577 |
| `noise_chop` | Part from the other devices and R_F | pA | 6.514 | 1.948 | 0.8063 | 0.4297 |
| `noise_chop` | Input voltage noise density of the chopped devices | nV/√Hz | 71.5 | 71.6 | 71.65 | 71.67 |
| `dc_op` | Raw offset without mismatch | mV | -5.829e-08 | -5.829e-08 | -5.829e-08 | -5.829e-08 |
| `dc_op` | Supply current | uA | 8.736 | 8.736 | 8.736 | 8.736 |
| `dc_op` | Static power of the core | uW | 28.83 | 28.83 | 28.83 | 28.83 |
| `dc_op` | Output common-mode error | mV | 0.01502 | 0.01502 | 0.01502 | 0.01502 |
| `dc_op` | Voltage at the bias pin | V | 1.021 | 1.021 | 1.021 | 1.021 |
| `swing` | Differential output swing, peak-to-peak | V | 6.452 | 6.544 | 6.564 | 6.569 |
| `thd` | Total harmonic distortion | % | 0.3006 | 0.2891 | 0.084 | 0.02955 |
| `thd` | Differential output amplitude, peak-to-peak | V | 2.902 | 2.903 | 2.828 | 2.808 |
| `cmfb_tran` | Output common-mode error after 0.5 ms | mV | 0.015 | 0.015 | 0.015 | 0.015 |
| `cmfb_tran` | Common-mode ripple (shows an oscillation) | mV | 0.1691 | 0.1691 | 0.1691 | 0.1691 |
| `cmfb_tran` | Start-up time to 20 mV | us | 111.3 | 111.3 | 111.3 | 111.3 |
| `cmfb_tran` | Supply current | uA | 8.741 | 8.741 | 8.741 | 8.741 |
| `cm_loop` | CMFB loop gain at 0.1 Hz | dB | 104.4 | 104.4 | 104.4 | 104.4 |
| `cm_loop` | CMFB unity-gain frequency | kHz | 351 | 351.2 | 351.2 | 351.2 |
| `cm_loop` | CMFB phase margin | ° | 71.89 | 71.91 | 71.91 | 71.92 |
| `cm_latch_lo` | Output common-mode error, start at 0 V | mV | 0.01502 | 0.01502 | 0.01502 | 0.01502 |
| `cm_latch_lo` | Recovery time to 20 mV, start at 0 V | us | 128.6 | 128.6 | 128.6 | 128.6 |
| `cm_latch_lo` | Supply current after the recovery, start at 0 V | uA | 8.736 | 8.736 | 8.736 | 8.736 |
| `cm_latch_hi` | Output common-mode error, start at VDD | mV | 0.01502 | 0.01502 | 0.01502 | 0.01502 |
| `cm_latch_hi` | Recovery time to 20 mV, start at VDD | us | 85.36 | 85.36 | 85.36 | 85.36 |
| `cm_latch_hi` | Supply current after the recovery, start at VDD | uA | 8.736 | 8.736 | 8.736 | 8.736 |
| `tran_small` | Delay | ns | 1067 | 2190 | 4237 | 5190 |
| `tran_small` | Rise time 10-90 % | ns | 1744 | 4847 | 9996 | 7839 |
| `tran_small` | Overshoot | % | 0.4339 | 4.276e-08 | 2.803e-08 | 4.084 |
| `tran_small` | Settling time 1 % | ns | 3061 | 1.020e+04 | 2.114e+04 | 2.385e+04 |
| `tran_large` | Positive slew rate | V/s | 7.396e+05 | 6.208e+05 | 3.426e+05 | 2.958e+05 |
| `tran_large` | Negative slew rate | V/s | 7.396e+05 | 6.208e+05 | 3.426e+05 | 2.958e+05 |
| `tran_large` | Rise time 10-90 % | ns | 2607 | 4156 | 9663 | 7790 |
| `tran_large` | Fall time 90-10 % | ns | 2607 | 4156 | 9663 | 7790 |
| `gain_tc` | Tempco per °C | ppm | 197.9 | 55.19 | 15.77 | 5.024 |
| `gain_tc` | Mean transimpedance per side | kΩ | 29.49 | 104.4 | 354.1 | 1003 |
| `icmr` | Lower limit | V | 0.05659 | 0.05659 | 0.05659 | 0.05659 |
| `icmr` | Upper limit | V | 2.402 | 2.402 | 2.402 | 2.402 |
| `icmr` | Margin around VDD/2 | mV | 751.9 | 751.9 | 751.9 | 751.9 |

## Results

Typ is the value at the typical condition. If the test uses more than one code, Typ is the range of the codes.
For a mismatch test (`mc`), Typ is the mean of the runs.

| Test | Value | Unit | Limit | Min | Typ | Max | Points | Profile | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `loop_gain` | Open-loop DC gain | dB | ≥ 75 | 92.35 | 98.85 | 101.8 | 180 | pvt | pass |
| `loop_gain` | Loop unity-gain frequency | kHz | – | 36.08 | 41.14 to 233.5 | 363.2 | 180 | pvt | info |
| `loop_gain` | Phase margin | ° | ≥ 50 | 55.35 | 61.6 to 85.25 | 97.85 | 180 | pvt | pass |
| `code_map` | Phase margin | ° | – | 20.73 | 20.73 to 83.4 | 83.4 | 16 | pvt | info |
| `transimp` | Transimpedance per side | kΩ | – | 25.62 | 26.09 to 1003 | 1008 | 180 | pvt | info |
| `transimp` | -3 dB bandwidth | kHz | ≥ 2.27 to ≤ 250 | 33.22 | 34.68 to 188.3 | 191.5 | 180 | pvt | pass |
| `transimp` | Equivalent noise bandwidth | kHz | ≥ 4 to ≤ 393 | 44.45 | 44.86 to 238 | 252.8 | 180 | pvt | pass |
| `transimp` | Attenuation at 25 kHz | dB | – | -0.03283 | -0.001225 to 1.714 | 1.881 | 180 | pvt | info |
| `noise` | Input-referred current noise, rms, 0.5-20 Hz | pA | ≤ 30 | 2.275 | 2.738 to 104.2 | 118.9 | 180 | pvt | **FAIL** (45 of 180) |
| `noise` | Signal-to-noise ratio | dB | ≥ 70 | 103.8 | 105.1 to 105.2 | 106.8 | 180 | pvt | pass |
| `noise` | Dynamic range | dB | ≥ 100 | 106.8 | 108.1 to 108.2 | 109.9 | 180 | pvt | pass |
| `noise_chop` | Input-referred current noise with chopping, rms, 0.5-20 Hz | pA | ≤ 30 | 0.3964 | 0.4578 to 8.89 | 10.47 | 180 | pvt | pass |
| `noise_chop` | Part from the chopped devices | pA | – | 0.1223 | 0.1577 to 6.05 | 7.217 | 180 | pvt | info |
| `noise_chop` | Part from the other devices and R_F | pA | – | 0.3769 | 0.4297 to 6.514 | 7.588 | 180 | pvt | info |
| `noise_chop` | Input voltage noise density of the chopped devices | nV/√Hz | – | 55.35 | 71.5 to 71.67 | 86.77 | 180 | pvt | info |
| `dc_op` | Raw offset without mismatch | mV | – | -1.618e-07 | -5.829e-08 | 1.504e-07 | 45 | pvt | info |
| `dc_op` | Supply current | uA | – | 8.198 | 8.736 | 9.217 | 45 | pvt | info |
| `dc_op` | Static power of the core | uW | ≤ 1500 | 24.59 | 28.83 | 33.18 | 45 | pvt | pass |
| `dc_op` | Output common-mode error | mV | – | 0.006129 | 0.01502 | 0.02478 | 45 | pvt | info |
| `dc_op` | Voltage at the bias pin | V | – | 0.9152 | 1.021 | 1.133 | 45 | pvt | info |
| `swing` | Differential output swing, peak-to-peak | V | ≥ 2.4 | 5.774 | 6.452 to 6.569 | 7.169 | 180 | pvt | pass |
| `thd` | Total harmonic distortion | % | ≤ 2 | 0.00232 | 0.02955 to 0.3006 | 0.8134 | 180 | pvt | pass |
| `thd` | Differential output amplitude, peak-to-peak | V | – | 2.804 | 2.808 to 2.903 | 2.94 | 180 | pvt | info |
| `cmfb_tran` | Output common-mode error after 0.5 ms | mV | ≥ -50 to ≤ 50 | 0.006 | 0.015 | 0.025 | 45 | pvt | pass |
| `cmfb_tran` | Common-mode ripple (shows an oscillation) | mV | – | 0.1258 | 0.1691 | 0.2643 | 45 | pvt | info |
| `cmfb_tran` | Start-up time to 20 mV | us | – | 97.76 | 111.3 | 145.7 | 45 | pvt | info |
| `cmfb_tran` | Supply current | uA | ≥ 4 to ≤ 100 | 8.201 | 8.741 | 9.223 | 45 | pvt | pass |
| `cm_loop` | CMFB loop gain at 0.1 Hz | dB | – | 102.3 | 104.4 | 105.7 | 180 | pvt | info |
| `cm_loop` | CMFB unity-gain frequency | kHz | – | 237.8 | 351 to 351.2 | 632.5 | 180 | pvt | info |
| `cm_loop` | CMFB phase margin | ° | ≥ 45 | 64.91 | 71.89 to 71.92 | 73.73 | 180 | pvt | pass |
| `cm_latch_lo` | Output common-mode error, start at 0 V | mV | ≥ -50 to ≤ 50 | 0.006129 | 0.01502 | 0.02478 | 44 | pvt | **ERROR** (1 without result) |
| `cm_latch_lo` | Recovery time to 20 mV, start at 0 V | us | – | 93.38 | 128.6 | 168.5 | 44 | pvt | **ERROR** (1 without result) |
| `cm_latch_lo` | Supply current after the recovery, start at 0 V | uA | ≥ 4 to ≤ 100 | 8.198 | 8.736 | 9.217 | 44 | pvt | **ERROR** (1 without result) |
| `cm_latch_hi` | Output common-mode error, start at VDD | mV | ≥ -50 to ≤ 50 | 0.006129 | 0.01502 | 0.02478 | 45 | pvt | pass |
| `cm_latch_hi` | Recovery time to 20 mV, start at VDD | us | – | 64.76 | 85.36 | 102.5 | 45 | pvt | info |
| `cm_latch_hi` | Supply current after the recovery, start at VDD | uA | ≥ 4 to ≤ 100 | 8.198 | 8.736 | 9.217 | 45 | pvt | pass |
| `tran_small` | Delay | ns | – | 956.3 | 1067 to 5190 | 5490 | 180 | pvt | info |
| `tran_small` | Rise time 10-90 % | ns | – | 1662 | 1744 to 9996 | 1.046e+04 | 180 | pvt | info |
| `tran_small` | Overshoot | % | – | 8.056e-09 | 2.803e-08 to 4.084 | 6.298 | 180 | pvt | info |
| `tran_small` | Settling time 1 % | ns | – | 2815 | 3061 to 2.385e+04 | 2.536e+04 | 180 | pvt | info |
| `tran_large` | Positive slew rate | V/s | – | 2.858e+05 | 2.958e+05 to 7.396e+05 | 7.493e+05 | 180 | pvt | info |
| `tran_large` | Negative slew rate | V/s | – | 2.858e+05 | 2.958e+05 to 7.396e+05 | 7.493e+05 | 180 | pvt | info |
| `tran_large` | Rise time 10-90 % | ns | – | 2572 | 2607 to 9663 | 1.002e+04 | 180 | pvt | info |
| `tran_large` | Fall time 90-10 % | ns | – | 2572 | 2607 to 9663 | 1.002e+04 | 180 | pvt | info |
| `gain_tc` | Tempco per °C | ppm | – | -415.9 | 5.024 to 197.9 | 300.7 | 180 | pvt | info |
| `gain_tc` | Mean transimpedance per side | kΩ | – | 27.6 | 29.49 to 1003 | 1008 | 180 | pvt | info |
| `icmr` | Lower limit | V | – | 0.05145 | 0.05659 | 0.1157 | 40 | pvt | **ERROR** (5 without result) |
| `icmr` | Upper limit | V | – | 1.891 | 2.402 | 2.895 | 40 | pvt | **ERROR** (5 without result) |
| `icmr` | Margin around VDD/2 | mV | ≥ 0 | 391.1 | 751.9 | 1095 | 40 | pvt | **ERROR** (5 without result) |
| `mc_cmrr` | CMRR at 10 Hz | dB | – | 73.94 | 89.61 | 130.8 | 200 | mc | info |
| `mc_cmrr` | CMRR at 1 kHz | dB | – | 72.59 | 87.37 | 115 | 200 | mc | info |
| `mc_cmrr` | CMRR at 100 kHz | dB | – | 24.14 | 36.52 | 77.27 | 200 | mc | info |
| `mc_psrr` | PSRR at 10 Hz | dB | – | 79.19 | 94.01 | 154.9 | 200 | mc | info |
| `mc_psrr` | PSRR at 1 kHz | dB | – | 77.78 | 91.81 | 124.8 | 200 | mc | info |
| `mc_psrr` | PSRR at 100 kHz | dB | – | 35.12 | 47.56 | 67.48 | 200 | mc | info |
| `mc_offset` | Raw offset | mV | – | -3.921 | 0.09986 | 4.639 | 200 | mc | info |
| `mc_vocm` | Output common-mode error | mV | ≥ -50 to ≤ 50 | -15.54 | -0.6619 | 19.58 | 200 | mc | pass |
| `mc_chop` | Output offset, clock stopped | mV | – | -3.92 | 0.1001 | 4.638 | 200 | mc | info |
| `mc_chop` | Output offset with chopping | mV | – | -0.4171 | -0.002308 | 0.536 | 200 | mc | info |
| `mc_chop` | Differential output ripple, peak-to-peak | mV | – | 0.4444 | 58.28 | 204.9 | 200 | mc | info |
| `mc_chop` | Common-mode ripple, peak-to-peak | mV | – | 0.1629 | 0.2941 | 1.997 | 200 | mc | info |
| `mc_chop` | Supply current | uA | ≥ 4 to ≤ 100 | 7.806 | 8.748 | 9.879 | 200 | mc | pass |

## Worst case of each limit

| Value | Worst | Unit | Condition |
| --- | --- | --- | --- |
| Open-loop DC gain (minimum) | 92.35 | dB | corner ss, cpd 7.5e-11, rfsel 0, temperature -40, vdd 3.0 |
| Phase margin (minimum) | 55.35 | ° | corner ss, cpd 7.5e-11, rfsel 3, temperature 85, vdd 3.0 |
| -3 dB bandwidth (minimum) | 33.22 | kHz | corner ss, rfsel 2, temperature -40, vdd 3.0 |
| -3 dB bandwidth (maximum) | 191.5 | kHz | corner ff, rfsel 0, temperature 85, vdd 3.3 |
| Equivalent noise bandwidth (minimum) | 44.45 | kHz | corner ss, rfsel 2, temperature -40, vdd 3.0 |
| Equivalent noise bandwidth (maximum) | 252.8 | kHz | corner ff, rfsel 0, temperature -40, vdd 3.6 |
| Input-referred current noise, rms, 0.5-20 Hz (maximum) | 118.9 | pA | corner sf, rfsel 0, temperature 85, vdd 3.6 |
| Signal-to-noise ratio (minimum) | 103.8 | dB | corner ss, rfsel 3, temperature 85, vdd 3.0 |
| Dynamic range (minimum) | 106.8 | dB | corner ss, rfsel 3, temperature 85, vdd 3.0 |
| Input-referred current noise with chopping, rms, 0.5-20 Hz (maximum) | 10.47 | pA | corner ff, rfsel 0, temperature 85, vdd 3.0 |
| Static power of the core (maximum) | 33.18 | uW | corner ff, temperature 85, vdd 3.6 |
| Differential output swing, peak-to-peak (minimum) | 5.774 | V | corner ss, rfsel 0, temperature 85, vdd 3.0 |
| Total harmonic distortion (maximum) | 0.8134 | % | corner ss, rfsel 0, temperature -40, vdd 3.0, vpp 2.8 |
| Output common-mode error after 0.5 ms (minimum) | 0.006 | mV | corner ss, temperature -40, vdd 3.0 |
| Output common-mode error after 0.5 ms (maximum) | 0.025 | mV | corner ff, temperature 85, vdd 3.6 |
| Supply current (minimum) | 8.201 | uA | corner ss, temperature -40, vdd 3.0 |
| Supply current (maximum) | 9.223 | uA | corner ff, temperature 85, vdd 3.6 |
| CMFB phase margin (minimum) | 64.91 | ° | corner ss, cpd 7.5e-11, rfsel 0, temperature 85, vdd 3.0 |
| Output common-mode error, start at VDD (minimum) | 0.006129 | mV | corner ss, temperature -40, vdd 3.0, vstart 1 |
| Output common-mode error, start at VDD (maximum) | 0.02478 | mV | corner sf, temperature 85, vdd 3.6, vstart 1 |
| Supply current after the recovery, start at VDD (minimum) | 8.198 | uA | corner ss, temperature -40, vdd 3.0, vstart 1 |
| Supply current after the recovery, start at VDD (maximum) | 9.217 | uA | corner ff, temperature 85, vdd 3.6, vstart 1 |
| Output common-mode error (minimum) | -15.54 | mV | corner tt_mm, temperature 27 |
| Output common-mode error (maximum) | 19.58 | mV | corner tt_mm, temperature 27 |
| Supply current (minimum) | 7.806 | uA | corner tt_mm, temperature 27 |
| Supply current (maximum) | 9.879 | uA | corner tt_mm, temperature 27 |

## Results for each code

Each cell gives the minimum and the maximum over the conditions.

| Value | Unit | rfsel=0 | rfsel=1 | rfsel=2 | rfsel=3 |
| --- | --- | --- | --- | --- | --- |
| Open-loop DC gain | dB | 92.35 to 101.8 | 92.35 to 101.8 | 92.35 to 101.8 | 92.35 to 101.8 |
| Loop unity-gain frequency | kHz | 176.9 to 363.2 | 129.5 to 275.6 | 83.56 to 153.9 | 36.08 to 49.31 |
| Phase margin | ° | 57.14 to 72.82 | 67.81 to 86.84 | 76.01 to 97.85 | 55.35 to 70.37 |
| Transimpedance per side | kΩ | 25.62 to 27.18 | 102.5 to 108.8 | 352.2 to 358.5 | 1001 to 1008 |
| -3 dB bandwidth | kHz | 172.7 to 191.5 | 63.58 to 72.42 | 33.22 to 35.75 | 39.17 to 39.89 |
| Equivalent noise bandwidth | kHz | 223.9 to 252.8 | 87.79 to 91.88 | 44.45 to 44.96 | 45.05 to 45.72 |
| Attenuation at 25 kHz | dB | -0.03283 to 0.03748 | 0.3455 to 0.5492 | 1.592 to 1.881 | 0.08784 to 0.7725 |
| Input-referred current noise, rms, 0.5-20 Hz | pA | 85.62 to 118.9 | 21.42 to 29.74 | 6.419 to 8.849 | 2.275 to 3.161 |
| Signal-to-noise ratio | dB | 103.9 to 106.8 | 103.9 to 106.8 | 103.9 to 106.8 | 103.8 to 106.7 |
| Dynamic range | dB | 106.9 to 109.9 | 106.9 to 109.8 | 106.9 to 109.8 | 106.8 to 109.7 |
| Input-referred current noise with chopping, rms, 0.5-20 Hz | pA | 7.282 to 10.47 | 2.039 to 2.866 | 0.7846 to 1.049 | 0.3964 to 0.5108 |
| Part from the chopped devices | pA | 4.703 to 7.217 | 1.177 to 1.806 | 0.3477 to 0.5362 | 0.1223 to 0.1903 |
| Part from the other devices and R_F | pA | 5.559 to 7.588 | 1.665 to 2.226 | 0.7031 to 0.9025 | 0.3769 to 0.4746 |
| Input voltage noise density of the chopped devices | nV/√Hz | 55.35 to 86.57 | 55.43 to 86.68 | 55.47 to 86.74 | 55.49 to 86.77 |
| Differential output swing, peak-to-peak | V | 5.774 to 7.084 | 5.904 to 7.155 | 5.953 to 7.168 | 5.964 to 7.169 |
| Total harmonic distortion | % | 0.03406 to 0.8134 | 0.02632 to 0.8034 | 0.00679 to 0.2403 | 0.00232 to 0.08518 |
| Differential output amplitude, peak-to-peak | V | 2.871 to 2.938 | 2.873 to 2.94 | 2.819 to 2.838 | 2.804 to 2.811 |
| CMFB loop gain at 0.1 Hz | dB | 102.3 to 105.7 | 102.3 to 105.7 | 102.3 to 105.7 | 102.3 to 105.7 |
| CMFB unity-gain frequency | kHz | 237.8 to 631.9 | 237.9 to 632.3 | 237.9 to 632.3 | 237.9 to 632.5 |
| CMFB phase margin | ° | 64.91 to 73.7 | 64.93 to 73.71 | 64.94 to 73.71 | 64.95 to 73.73 |
| Delay | ns | 956.3 to 1197 | 2089 to 2293 | 4097 to 4378 | 4854 to 5490 |
| Rise time 10-90 % | ns | 1662 to 2177 | 4638 to 5366 | 9721 to 1.046e+04 | 7836 to 7918 |
| Overshoot | % | 8.056e-09 to 1.906 | 9.69e-09 to 4.276e-08 | 1.467e-08 to 7.576e-08 | 1.808 to 6.298 |
| Settling time 1 % | ns | 2815 to 4729 | 9501 to 1.150e+04 | 2.036e+04 to 2.225e+04 | 2.110e+04 to 2.536e+04 |
| Positive slew rate | V/s | 7.279e+05 to 7.493e+05 | 6.070e+05 to 6.411e+05 | 3.348e+05 to 3.529e+05 | 2.858e+05 to 3.083e+05 |
| Negative slew rate | V/s | 7.279e+05 to 7.493e+05 | 6.070e+05 to 6.411e+05 | 3.348e+05 to 3.529e+05 | 2.858e+05 to 3.083e+05 |
| Rise time 10-90 % | ns | 2572 to 2654 | 4003 to 4369 | 9351 to 1.002e+04 | 7776 to 7854 |
| Fall time 90-10 % | ns | 2572 to 2654 | 4003 to 4370 | 9351 to 1.002e+04 | 7776 to 7854 |
| Tempco per °C | ppm | -415.9 to 300.7 | -135 to 85.84 | -40.14 to 26.52 | -12.93 to 10.75 |
| Mean transimpedance per side | kΩ | 27.6 to 33.77 | 102.5 to 108.8 | 352.2 to 358.5 | 1001 to 1008 |

| Value | Unit | rfsel=0 cfsel=0 | rfsel=1 cfsel=0 | rfsel=2 cfsel=0 | rfsel=3 cfsel=0 | rfsel=0 cfsel=1 | rfsel=1 cfsel=1 | rfsel=2 cfsel=1 | rfsel=3 cfsel=1 | rfsel=0 cfsel=2 | rfsel=1 cfsel=2 | rfsel=2 cfsel=2 | rfsel=3 cfsel=2 | rfsel=0 cfsel=3 | rfsel=1 cfsel=3 | rfsel=2 cfsel=3 | rfsel=3 cfsel=3 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Phase margin | ° | 20.73 | 25.25 | 38.49 | 56.83 | 37.02 | 55.14 | 74.76 | 83.4 | 48.77 | 68.19 | 79.06 | 82.41 | 57.23 | 72.92 | 79.06 | 80.8 |

## Mismatch

| Value | Unit | Runs | Mean | Sigma | Min | Max |
| --- | --- | --- | --- | --- | --- | --- |
| CMRR at 10 Hz | dB | 200 | 89.61 | 10.38 | 73.94 | 130.8 |
| CMRR at 1 kHz | dB | 200 | 87.37 | 8.804 | 72.59 | 115 |
| CMRR at 100 kHz | dB | 200 | 36.52 | 7.153 | 24.14 | 77.27 |
| PSRR at 10 Hz | dB | 200 | 94.01 | 10.66 | 79.19 | 154.9 |
| PSRR at 1 kHz | dB | 200 | 91.81 | 8.166 | 77.78 | 124.8 |
| PSRR at 100 kHz | dB | 200 | 47.56 | 6.083 | 35.12 | 67.48 |
| Raw offset | mV | 200 | 0.09986 | 1.637 | -3.921 | 4.639 |
| Output common-mode error | mV | 200 | -0.6619 | 6.427 | -15.54 | 19.58 |
| Output offset, clock stopped | mV | 200 | 0.1001 | 1.637 | -3.92 | 4.638 |
| Output offset with chopping | mV | 200 | -0.002308 | 0.1634 | -0.4171 | 0.536 |
| Differential output ripple, peak-to-peak | mV | 200 | 58.28 | 44.1 | 0.4444 | 204.9 |
| Common-mode ripple, peak-to-peak | mV | 200 | 0.2941 | 0.2308 | 0.1629 | 1.997 |
| Supply current | uA | 200 | 8.748 | 0.4149 | 7.806 | 9.879 |

## Tests

- `loop_gain`: Loop gain with CPD = 75 pF; paired RF/CF codes. Run `RUN_2027-01-02_17-22-49`, schematic.
- `code_map`: Information: phase margin of every RF/CF pair, CPD = 75 pF, typical corner. Run `RUN_2027-01-02_05-01-00`, schematic.
- `transimp`: Differential AC current input; RF_EFF is half of the differential gain. Run `RUN_2027-01-02_17-22-49`, schematic.
- `noise`: Input current noise 0.5-20 Hz, chopper clock stopped; SNR and DR at 2.8 Vpp. Run `RUN_2027-01-02_12-18-14`, schematic.
- `noise_chop`: Input current noise 0.5-20 Hz with the 25 kHz choppers, from the noise at the odd clock harmonics. Run `RUN_2027-01-02_12-18-14`, schematic.
- `dc_op`: Zero input current. Run `RUN_2027-01-02_17-22-49`, schematic.
- `swing`: Differential swing at 1 dB gain compression. Run `RUN_2027-01-02_11-27-30`, schematic.
- `thd`: 20 Hz sine, 2.8 Vpp differential, ideal CMFB. Run `RUN_2027-01-02_11-27-30`, schematic.
- `cmfb_tran`: Power-up with the continuous-time CMFB and the 25 kHz chopper clock. Run `RUN_2027-01-02_17-46-51`, schematic.
- `cm_loop`: Loop gain of the CMFB loop with CPD = 75 pF; paired RF/CF codes. Run `RUN_2027-01-02_17-22-49`, schematic.
- `cm_latch_lo`: Both outputs start at 0 V and must return to VCM. Run `RUN_2027-01-02_17-46-51`, schematic.
- `cm_latch_hi`: Both outputs start at VDD and must return to VCM. Run `RUN_2027-01-02_17-46-51`, schematic.
- `tran_small`: Information: 100 mV differential step. Run `RUN_2027-01-02_05-01-00`, schematic.
- `tran_large`: Information: 2.4 V differential step. Run `RUN_2027-01-02_05-01-00`, schematic.
- `gain_tc`: Information: slope over 10 °C around each temperature. Run `RUN_2027-01-02_05-01-00`, schematic.
- `icmr`: Range of VCM that the output follows within 20 mV; MARGIN is the distance from VDD/2. Run `RUN_2027-01-02_17-46-51`, schematic.
- `mc_cmrr`: Information: VCM to differential output; zero mismatch gives an infinite result. Run `RUN_2027-01-02_18-19-07`, schematic.
- `mc_psrr`: Information: VDD to differential output; zero mismatch gives an infinite result. Run `RUN_2027-01-02_18-19-07`, schematic.
- `mc_offset`: Chopper clock stopped. Run `RUN_2027-01-02_18-19-07`, schematic.
- `mc_vocm`: Output common-mode error with mismatch. Run `RUN_2027-01-02_18-19-07`, schematic.
- `mc_chop`: Transient with the 25 kHz chopper clock, R_F = 1 MΩ. Run `RUN_2027-01-02_18-19-07`, schematic.

## Plots

![Loop gain](img/loop_gain_A_OL_vs_temperature.png)

![Loop gain](img/loop_gain_PM_vs_rfsel.png)

![Loop gain](img/loop_gain_PM_vs_temperature.png)

![Transimpedance](img/transimp_F3DB_vs_temperature.png)

![Transimpedance](img/transimp_RF_EFF_vs_temperature.png)

![Noise without chopping](img/noise_IRN_vs_temperature.png)

![Noise with chopping](img/noise_chop_IRN_CH_vs_temperature.png)

![Operating point](img/dc_op_IDD_vs_temperature.png)

![Output swing](img/swing_SWING_vs_vdd.png)

![Total harmonic distortion](img/thd_THD_vs_rfsel.png)

![Common-mode loop](img/cm_loop_CM_PM_vs_temperature.png)
