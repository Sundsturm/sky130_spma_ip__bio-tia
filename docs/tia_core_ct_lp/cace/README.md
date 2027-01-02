# tia_core_ct_lp: CACE results

`scripts/characterize.py` writes this file. Do not edit it.

- Limits met: **18 of 21**
- PDK: sky130B, ngspice, PDK combined models
- Layout and post-layout results: TBA

`info` shows that the proposal has no limit for the value.

## Typical values

Condition: corner tt, 27 °C, VDD = 3.3 V, schematic. Use these values to compare the cell with other designs.

`rfsel`: RF code: 0..3 = 25k, 100k, 350k, 1M.

| Test | Value | Unit | rfsel=0 | rfsel=1 | rfsel=2 | rfsel=3 |
| --- | --- | --- | --- | --- | --- | --- |
| `loop_gain` | Open-loop DC gain | dB | 104.5 | 104.5 | 104.5 | 104.5 |
| `loop_gain` | Loop unity-gain frequency | kHz | 249.5 | 176.3 | 110.3 | 45.81 |
| `loop_gain` | Phase margin | ° | 57.23 | 68.19 | 74.76 | 56.83 |
| `transimp` | Transimpedance per side | kΩ | 29.48 | 104.4 | 354.1 | 1003 |
| `transimp` | -3 dB bandwidth | kHz | 197 | 71.59 | 34.8 | 43.62 |
| `transimp` | Equivalent noise bandwidth | kHz | 229.8 | 92.9 | 46.11 | 48.5 |
| `transimp` | Attenuation at 25 kHz | dB | 0.04354 | 0.4678 | 1.769 | 0.4755 |
| `noise` | Input-referred current noise, rms, 0.5-20 Hz | pA | 86.25 | 24.38 | 7.209 | 2.565 |
| `noise` | Signal-to-noise ratio | dB | 105.8 | 105.8 | 105.8 | 105.7 |
| `noise` | Dynamic range | dB | 108.8 | 108.8 | 108.8 | 108.7 |
| `noise_chop` | Input-referred current noise with chopping, rms, 0.5-20 Hz | pA | 7.127 | 2.272 | 0.8769 | 0.4467 |
| `noise_chop` | Part from the chopped devices | pA | 4.861 | 1.374 | 0.4054 | 0.1431 |
| `noise_chop` | Part from the other devices and R_F | pA | 5.213 | 1.809 | 0.7776 | 0.4231 |
| `noise_chop` | Input voltage noise density of the chopped devices | nV/√Hz | 64.9 | 64.98 | 65.03 | 65.05 |
| `dc_op` | Raw offset without mismatch | mV | 2.334e-07 | 2.334e-07 | 2.334e-07 | 2.334e-07 |
| `dc_op` | Supply current | uA | 29.57 | 29.57 | 29.57 | 29.57 |
| `dc_op` | Static power of the core | uW | 97.57 | 97.57 | 97.57 | 97.57 |
| `dc_op` | Output common-mode error | mV | 0.01465 | 0.01465 | 0.01465 | 0.01465 |
| `dc_op` | Voltage at the bias pin | V | 1.057 | 1.057 | 1.057 | 1.057 |
| `swing` | Differential output swing, peak-to-peak | V | 5.058 | 6.569 | 6.575 | 6.574 |
| `thd` | Total harmonic distortion | % | 1.08 | 0.2896 | 0.08414 | 0.02958 |
| `thd` | Differential output amplitude, peak-to-peak | V | 3.217 | 2.904 | 2.828 | 2.808 |
| `cmfb_tran` | Output common-mode error after 3 ms | mV | 0.015 | 0.015 | 0.015 | 0.015 |
| `cmfb_tran` | Common-mode ripple (shows an oscillation) | mV | 0.2224 | 0.2224 | 0.2224 | 0.2224 |
| `cmfb_tran` | Start-up time to 20 mV | us | 98.79 | 98.79 | 98.79 | 98.79 |
| `cmfb_tran` | Supply current | uA | 29.57 | 29.57 | 29.57 | 29.57 |
| `cm_loop` | CMFB loop gain at 0.1 Hz | dB | 103.8 | 103.8 | 103.8 | 103.8 |
| `cm_loop` | CMFB unity-gain frequency | kHz | 647.9 | 647.9 | 647.9 | 647.9 |
| `cm_loop` | CMFB phase margin | ° | 68.33 | 68.33 | 68.33 | 68.34 |
| `cm_latch_lo` | Output common-mode error, start at 0 V | mV | 0.01465 | 0.01465 | 0.01465 | 0.01465 |
| `cm_latch_lo` | Recovery time to 20 mV, start at 0 V | us | 58.2 | 58.2 | 58.2 | 58.2 |
| `cm_latch_lo` | Supply current after the recovery, start at 0 V | uA | 29.57 | 29.57 | 29.57 | 29.57 |
| `cm_latch_hi` | Output common-mode error, start at VDD | mV | 0.01465 | 0.01465 | 0.01465 | 0.01465 |
| `cm_latch_hi` | Recovery time to 20 mV, start at VDD | us | 28.05 | 28.05 | 28.05 | 28.05 |
| `cm_latch_hi` | Supply current after the recovery, start at VDD | uA | 29.57 | 29.57 | 29.57 | 29.57 |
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
| `icmr` | Lower limit | V | 0.05522 | 0.05522 | 0.05522 | 0.05522 |
| `icmr` | Upper limit | V | 2.753 | 2.753 | 2.753 | 2.753 |
| `icmr` | Margin around VDD/2 | mV | 1103 | 1103 | 1103 | 1103 |

## Results

Typ is the value at the typical condition. If the test uses more than one code, Typ is the range of the codes.
For a mismatch test (`mc`), Typ is the mean of the runs.

| Test | Value | Unit | Limit | Min | Typ | Max | Points | Profile | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `loop_gain` | Open-loop DC gain | dB | ≥ 75 | 97.48 | 104.5 | 107.1 | 180 | pvt | pass |
| `loop_gain` | Loop unity-gain frequency | kHz | – | 40.56 | 45.81 to 249.5 | 303.2 | 180 | pvt | info |
| `loop_gain` | Phase margin | ° | ≥ 50 | 52.89 | 56.83 to 74.76 | 78.74 | 180 | pvt | pass |
| `code_map` | Phase margin | ° | – | 20.73 | 20.73 to 83.4 | 83.4 | 16 | pvt | info |
| `transimp` | Transimpedance per side | kΩ | – | 27.6 | 29.48 to 1003 | 1008 | 180 | pvt | info |
| `transimp` | -3 dB bandwidth | kHz | ≥ 2.27 to ≤ 250 | 33.31 | 34.8 to 197 | 206.3 | 180 | pvt | pass |
| `transimp` | Equivalent noise bandwidth | kHz | ≥ 4 to ≤ 393 | 45.69 | 46.11 to 229.8 | 242.1 | 180 | pvt | pass |
| `transimp` | Attenuation at 25 kHz | dB | – | 0.02303 | 0.04354 to 1.769 | 1.92 | 180 | pvt | info |
| `noise` | Input-referred current noise, rms, 0.5-20 Hz | pA | ≤ 30 | 2.145 | 2.565 to 86.25 | 100.1 | 180 | pvt | **FAIL** (45 of 180) |
| `noise` | Signal-to-noise ratio | dB | ≥ 70 | 104.4 | 105.7 to 105.8 | 107.4 | 180 | pvt | pass |
| `noise` | Dynamic range | dB | ≥ 100 | 107.4 | 108.7 to 108.8 | 110.4 | 180 | pvt | pass |
| `noise_chop` | Input-referred current noise with chopping, rms, 0.5-20 Hz | pA | ≤ 30 | 0.388 | 0.4467 to 7.127 | 8.483 | 180 | pvt | pass |
| `noise_chop` | Part from the chopped devices | pA | – | 0.1113 | 0.1431 to 4.861 | 5.903 | 180 | pvt | info |
| `noise_chop` | Part from the other devices and R_F | pA | – | 0.3715 | 0.4231 to 5.213 | 6.092 | 180 | pvt | info |
| `noise_chop` | Input voltage noise density of the chopped devices | nV/√Hz | – | 50.37 | 64.9 to 65.05 | 78.71 | 180 | pvt | info |
| `dc_op` | Raw offset without mismatch | mV | – | -2.244e-07 | 2.334e-07 | 3.156e-07 | 45 | pvt | info |
| `dc_op` | Supply current | uA | – | 26.32 | 29.57 | 32.59 | 45 | pvt | info |
| `dc_op` | Static power of the core | uW | ≤ 1500 | 78.95 | 97.57 | 117.3 | 45 | pvt | pass |
| `dc_op` | Output common-mode error | mV | – | 0.004773 | 0.01465 | 0.02467 | 45 | pvt | info |
| `dc_op` | Voltage at the bias pin | V | – | 0.9543 | 1.057 | 1.165 | 45 | pvt | info |
| `swing` | Differential output swing, peak-to-peak | V | ≥ 2.4 | 1.07 | 5.058 to 6.575 | 7.176 | 180 | pvt | **FAIL** (10 of 180) |
| `thd` | Total harmonic distortion | % | ≤ 2 | 0.002331 | 0.02958 to 1.08 | 2.701 | 180 | pvt | **FAIL** (4 of 180) |
| `thd` | Differential output amplitude, peak-to-peak | V | – | 2.804 | 2.808 to 3.217 | 3.355 | 180 | pvt | info |
| `cmfb_tran` | Output common-mode error after 3 ms | mV | ≥ -50 to ≤ 50 | 0.005 | 0.015 | 0.025 | 45 | pvt | pass |
| `cmfb_tran` | Common-mode ripple (shows an oscillation) | mV | – | 0.1658 | 0.2224 | 0.3772 | 45 | pvt | info |
| `cmfb_tran` | Start-up time to 20 mV | us | – | 97.73 | 98.79 | 109.2 | 45 | pvt | info |
| `cmfb_tran` | Supply current | uA | ≥ 10 to ≤ 100 | 26.32 | 29.57 | 32.6 | 45 | pvt | pass |
| `cm_loop` | CMFB loop gain at 0.1 Hz | dB | – | 101 | 103.8 | 105.1 | 180 | pvt | info |
| `cm_loop` | CMFB unity-gain frequency | kHz | – | 517.9 | 647.9 | 886 | 180 | pvt | info |
| `cm_loop` | CMFB phase margin | ° | ≥ 45 | 66.58 | 68.33 to 68.34 | 69.77 | 180 | pvt | pass |
| `cm_latch_lo` | Output common-mode error, start at 0 V | mV | ≥ -50 to ≤ 50 | 0.004773 | 0.01465 | 0.02467 | 45 | pvt | pass |
| `cm_latch_lo` | Recovery time to 20 mV, start at 0 V | us | – | 47.78 | 58.2 | 68.46 | 45 | pvt | info |
| `cm_latch_lo` | Supply current after the recovery, start at 0 V | uA | ≥ 10 to ≤ 100 | 26.32 | 29.57 | 32.59 | 45 | pvt | pass |
| `cm_latch_hi` | Output common-mode error, start at VDD | mV | ≥ -50 to ≤ 50 | 0.004773 | 0.01465 | 0.02467 | 45 | pvt | pass |
| `cm_latch_hi` | Recovery time to 20 mV, start at VDD | us | – | 15.93 | 28.05 | 39.25 | 45 | pvt | info |
| `cm_latch_hi` | Supply current after the recovery, start at VDD | uA | ≥ 10 to ≤ 100 | 26.32 | 29.57 | 32.59 | 45 | pvt | pass |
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
| `icmr` | Lower limit | V | – | 0.05155 | 0.05522 | 0.1489 | 45 | pvt | info |
| `icmr` | Upper limit | V | – | 2.176 | 2.753 | 3.3 | 45 | pvt | info |
| `icmr` | Margin around VDD/2 | mV | ≥ 0 | 676.1 | 1103 | 1500 | 45 | pvt | pass |
| `mc_cmrr` | CMRR at 10 Hz | dB | – | 74.76 | 89.93 | 148.3 | 200 | mc | info |
| `mc_cmrr` | CMRR at 1 kHz | dB | – | 73.37 | 87.73 | 116.9 | 200 | mc | info |
| `mc_cmrr` | CMRR at 100 kHz | dB | – | 34.01 | 45.68 | 69.34 | 200 | mc | info |
| `mc_psrr` | PSRR at 10 Hz | dB | – | 81.7 | 95.46 | 132.7 | 200 | mc | info |
| `mc_psrr` | PSRR at 1 kHz | dB | – | 80.33 | 93.42 | 122.9 | 200 | mc | info |
| `mc_psrr` | PSRR at 100 kHz | dB | – | 39.54 | 52.57 | 75.15 | 200 | mc | info |
| `mc_offset` | Raw offset | mV | – | -3.806 | 0.1058 | 4.537 | 200 | mc | info |
| `mc_vocm` | Output common-mode error | mV | ≥ -50 to ≤ 50 | -19.7 | 0.5177 | 16.41 | 200 | mc | pass |
| `mc_chop` | Output offset, clock stopped | mV | – | -3.806 | 0.1058 | 4.537 | 200 | mc | info |
| `mc_chop` | Output offset with chopping | mV | – | -0.4496 | 0.002175 | 0.4947 | 200 | mc | info |
| `mc_chop` | Differential output ripple, peak-to-peak | mV | – | 0.7264 | 61.15 | 221.2 | 200 | mc | info |
| `mc_chop` | Common-mode ripple, peak-to-peak | mV | – | 0.1897 | 0.2441 | 0.6629 | 200 | mc | info |
| `mc_chop` | Supply current | uA | ≥ 10 to ≤ 100 | 25.01 | 29.8 | 35.9 | 200 | mc | pass |

## Worst case of each limit

| Value | Worst | Unit | Condition |
| --- | --- | --- | --- |
| Open-loop DC gain (minimum) | 97.48 | dB | corner ss, cpd 7.5e-11, rfsel 0, temperature -40, vdd 3.0 |
| Phase margin (minimum) | 52.89 | ° | corner ss, cpd 7.5e-11, rfsel 0, temperature 85, vdd 3.0 |
| -3 dB bandwidth (minimum) | 33.31 | kHz | corner ss, rfsel 2, temperature -40, vdd 3.0 |
| -3 dB bandwidth (maximum) | 206.3 | kHz | corner ff, rfsel 0, temperature 85, vdd 3.6 |
| Equivalent noise bandwidth (minimum) | 45.69 | kHz | corner ss, rfsel 2, temperature -40, vdd 3.0 |
| Equivalent noise bandwidth (maximum) | 242.1 | kHz | corner ff, rfsel 0, temperature -40, vdd 3.6 |
| Input-referred current noise, rms, 0.5-20 Hz (maximum) | 100.1 | pA | corner ff, rfsel 0, temperature 85, vdd 3.6 |
| Signal-to-noise ratio (minimum) | 104.4 | dB | corner ss, rfsel 3, temperature 85, vdd 3.0 |
| Dynamic range (minimum) | 107.4 | dB | corner ss, rfsel 3, temperature 85, vdd 3.0 |
| Input-referred current noise with chopping, rms, 0.5-20 Hz (maximum) | 8.483 | pA | corner ff, rfsel 0, temperature 85, vdd 3.6 |
| Static power of the core (maximum) | 117.3 | uW | corner ff, temperature 85, vdd 3.6 |
| Differential output swing, peak-to-peak (minimum) | 1.07 | V | corner ss, rfsel 0, temperature -40, vdd 3.0 |
| Total harmonic distortion (maximum) | 2.701 | % | corner ss, rfsel 0, temperature -40, vdd 3.0, vpp 2.8 |
| Output common-mode error after 3 ms (minimum) | 0.005 | mV | corner ss, temperature -40, vdd 3.0 |
| Output common-mode error after 3 ms (maximum) | 0.025 | mV | corner ff, temperature 85, vdd 3.6 |
| Supply current (minimum) | 26.32 | uA | corner ss, temperature -40, vdd 3.0 |
| Supply current (maximum) | 32.6 | uA | corner ff, temperature 85, vdd 3.6 |
| CMFB phase margin (minimum) | 66.58 | ° | corner ss, cpd 7.5e-11, rfsel 0, temperature 85, vdd 3.0 |
| Output common-mode error, start at 0 V (minimum) | 0.004773 | mV | corner ss, temperature -40, vdd 3.0, vstart 0 |
| Output common-mode error, start at 0 V (maximum) | 0.02467 | mV | corner ff, temperature 85, vdd 3.6, vstart 0 |
| Supply current after the recovery, start at 0 V (minimum) | 26.32 | uA | corner ss, temperature -40, vdd 3.0, vstart 0 |
| Supply current after the recovery, start at 0 V (maximum) | 32.59 | uA | corner ff, temperature 85, vdd 3.6, vstart 0 |
| Output common-mode error, start at VDD (minimum) | 0.004773 | mV | corner ss, temperature -40, vdd 3.0, vstart 1 |
| Output common-mode error, start at VDD (maximum) | 0.02467 | mV | corner ff, temperature 85, vdd 3.6, vstart 1 |
| Supply current after the recovery, start at VDD (minimum) | 26.32 | uA | corner ss, temperature -40, vdd 3.0, vstart 1 |
| Supply current after the recovery, start at VDD (maximum) | 32.59 | uA | corner ff, temperature 85, vdd 3.6, vstart 1 |
| Margin around VDD/2 (minimum) | 676.1 | mV | corner sf, temperature -40, vdd 3.0 |
| Output common-mode error (minimum) | -19.7 | mV | corner tt_mm, temperature 27 |
| Output common-mode error (maximum) | 16.41 | mV | corner tt_mm, temperature 27 |
| Supply current (minimum) | 25.01 | uA | corner tt_mm, temperature 27 |
| Supply current (maximum) | 35.9 | uA | corner tt_mm, temperature 27 |

## Results for each code

Each cell gives the minimum and the maximum over the conditions.

| Value | Unit | rfsel=0 | rfsel=1 | rfsel=2 | rfsel=3 |
| --- | --- | --- | --- | --- | --- |
| Open-loop DC gain | dB | 97.48 to 107.1 | 97.48 to 107.1 | 97.48 to 107.1 | 97.48 to 107.1 |
| Loop unity-gain frequency | kHz | 214.4 to 303.2 | 151.7 to 215.7 | 94.59 to 135 | 40.56 to 54.03 |
| Phase margin | ° | 52.89 to 63.48 | 63.36 to 73.8 | 71.44 to 78.74 | 53.38 to 61.38 |
| Transimpedance per side | kΩ | 27.6 to 33.89 | 102.5 to 108.8 | 352.2 to 358.6 | 1001 to 1008 |
| -3 dB bandwidth | kHz | 159 to 206.3 | 64.95 to 74.42 | 33.31 to 35.68 | 43.19 to 43.63 |
| Equivalent noise bandwidth | kHz | 205 to 242.1 | 90.22 to 94.23 | 45.69 to 46.33 | 48.33 to 48.62 |
| Attenuation at 25 kHz | dB | 0.02303 to 0.1015 | 0.4141 to 0.5907 | 1.677 to 1.92 | 0.1987 to 0.7789 |
| Input-referred current noise, rms, 0.5-20 Hz | pA | 64.43 to 100.1 | 20.09 to 27.78 | 6.045 to 8.254 | 2.145 to 2.952 |
| Signal-to-noise ratio | dB | 104.5 to 107.4 | 104.5 to 107.4 | 104.5 to 107.3 | 104.4 to 107.2 |
| Dynamic range | dB | 107.5 to 110.4 | 107.5 to 110.4 | 107.5 to 110.3 | 107.4 to 110.3 |
| Input-referred current noise with chopping, rms, 0.5-20 Hz | pA | 5.318 to 8.483 | 1.88 to 2.632 | 0.7499 to 0.9938 | 0.388 to 0.4969 |
| Part from the chopped devices | pA | 3.439 to 5.903 | 1.072 to 1.636 | 0.3164 to 0.4861 | 0.1113 to 0.1726 |
| Part from the other devices and R_F | pA | 4.056 to 6.092 | 1.545 to 2.062 | 0.6795 to 0.8678 | 0.3715 to 0.4665 |
| Input voltage noise density of the chopped devices | nV/√Hz | 50.37 to 78.54 | 50.43 to 78.63 | 50.47 to 78.68 | 50.49 to 78.71 |
| Differential output swing, peak-to-peak | V | 1.07 to 7.15 | 5.956 to 7.173 | 5.972 to 7.176 | 5.972 to 7.175 |
| Total harmonic distortion | % | 0.1539 to 2.701 | 0.02648 to 0.8045 | 0.006831 to 0.2406 | 0.002331 to 0.08526 |
| Differential output amplitude, peak-to-peak | V | 3.099 to 3.355 | 2.873 to 2.94 | 2.819 to 2.838 | 2.804 to 2.811 |
| CMFB loop gain at 0.1 Hz | dB | 101 to 105.1 | 101 to 105.1 | 101 to 105.1 | 101 to 105.1 |
| CMFB unity-gain frequency | kHz | 517.9 to 885.9 | 517.9 to 885.9 | 517.9 to 885.9 | 517.9 to 886 |
| CMFB phase margin | ° | 66.58 to 69.76 | 66.58 to 69.76 | 66.58 to 69.76 | 66.59 to 69.77 |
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
| CMRR at 10 Hz | dB | 200 | 89.93 | 10.78 | 74.76 | 148.3 |
| CMRR at 1 kHz | dB | 200 | 87.73 | 8.869 | 73.37 | 116.9 |
| CMRR at 100 kHz | dB | 200 | 45.68 | 6.187 | 34.01 | 69.34 |
| PSRR at 10 Hz | dB | 200 | 95.46 | 9.932 | 81.7 | 132.7 |
| PSRR at 1 kHz | dB | 200 | 93.42 | 8.483 | 80.33 | 122.9 |
| PSRR at 100 kHz | dB | 200 | 52.57 | 7.166 | 39.54 | 75.15 |
| Raw offset | mV | 200 | 0.1058 | 1.571 | -3.806 | 4.537 |
| Output common-mode error | mV | 200 | 0.5177 | 6.672 | -19.7 | 16.41 |
| Output offset, clock stopped | mV | 200 | 0.1058 | 1.571 | -3.806 | 4.537 |
| Output offset with chopping | mV | 200 | 0.002175 | 0.149 | -0.4496 | 0.4947 |
| Differential output ripple, peak-to-peak | mV | 200 | 61.15 | 46.62 | 0.7264 | 221.2 |
| Common-mode ripple, peak-to-peak | mV | 200 | 0.2441 | 0.06353 | 0.1897 | 0.6629 |
| Supply current | uA | 200 | 29.8 | 2.233 | 25.01 | 35.9 |

## Tests

- `loop_gain`: Loop gain with CPD = 75 pF; paired RF/CF codes. Run `RUN_2027-01-02_05-01-00`, schematic.
- `code_map`: Information: phase margin of every RF/CF pair, CPD = 75 pF, typical corner. Run `RUN_2027-01-02_05-01-00`, schematic.
- `transimp`: Differential AC current input; RF_EFF is half of the differential gain. Run `RUN_2027-01-02_05-01-00`, schematic.
- `noise`: Input current noise 0.5-20 Hz, chopper clock stopped; SNR and DR at 2.8 Vpp. Run `RUN_2027-01-02_07-55-45`, schematic.
- `noise_chop`: Input current noise 0.5-20 Hz with the 25 kHz choppers, from the noise at the odd clock harmonics. Run `RUN_2027-01-02_07-55-45`, schematic.
- `dc_op`: Zero input current. Run `RUN_2027-01-02_05-01-00`, schematic.
- `swing`: Differential swing at 1 dB gain compression. Run `RUN_2027-01-02_05-01-00`, schematic.
- `thd`: 20 Hz sine, 2.8 Vpp differential, ideal CMFB. Run `RUN_2027-01-02_05-01-00`, schematic.
- `cmfb_tran`: Power-up with the continuous-time CMFB and the 25 kHz chopper clock. Run `RUN_2027-01-02_05-01-00`, schematic.
- `cm_loop`: Loop gain of the CMFB loop with CPD = 75 pF; paired RF/CF codes. Run `RUN_2027-01-02_05-01-00`, schematic.
- `cm_latch_lo`: Both outputs start at 0 V and must return to VCM. Run `RUN_2027-01-02_05-01-00`, schematic.
- `cm_latch_hi`: Both outputs start at VDD and must return to VCM. Run `RUN_2027-01-02_05-01-00`, schematic.
- `tran_small`: Information: 100 mV differential step. Run `RUN_2027-01-02_05-01-00`, schematic.
- `tran_large`: Information: 2.4 V differential step. Run `RUN_2027-01-02_05-01-00`, schematic.
- `gain_tc`: Information: slope over 10 °C around each temperature. Run `RUN_2027-01-02_05-01-00`, schematic.
- `icmr`: Range of VCM that the output follows within 20 mV; MARGIN is the distance from VDD/2. Run `RUN_2027-01-02_08-18-48`, schematic.
- `mc_cmrr`: Information: VCM to differential output; zero mismatch gives an infinite result. Run `RUN_2027-01-02_06-48-59`, schematic.
- `mc_psrr`: Information: VDD to differential output; zero mismatch gives an infinite result. Run `RUN_2027-01-02_06-48-59`, schematic.
- `mc_offset`: Chopper clock stopped. Run `RUN_2027-01-02_06-48-59`, schematic.
- `mc_vocm`: Output common-mode error with mismatch. Run `RUN_2027-01-02_06-48-59`, schematic.
- `mc_chop`: Transient with the 25 kHz chopper clock, R_F = 1 MΩ. Run `RUN_2027-01-02_06-48-59`, schematic.
