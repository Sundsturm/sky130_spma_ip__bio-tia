# tia_core_ct: CACE results

`scripts/characterize.py` writes this file. Do not edit it.

- Limits met: **16 of 19**
- PDK: sky130B, ngspice, PDK combined models
- Layout and post-layout results: TBA

`info` shows that the proposal has no limit for the value.

## Typical values

Condition: corner tt, 27 °C, VDD = 3.3 V, schematic. Use these values to compare the cell with other designs.

`rfsel`: RF code: 0..3 = 25k, 100k, 350k, 1M.

| Test | Value | Unit | rfsel=0 | rfsel=1 | rfsel=2 | rfsel=3 |
| --- | --- | --- | --- | --- | --- | --- |
| `loop_gain` | Open-loop DC gain | dB | 121.1 | 121.1 | 121.1 | 121.1 |
| `loop_gain` | Loop unity-gain frequency | kHz | 369.2 | 265.6 | 167.2 | 64.87 |
| `loop_gain` | Phase margin | ° | 58.83 | 68.82 | 76.82 | 64.18 |
| `transimp` | Transimpedance per side | kΩ | 29.48 | 104.4 | 354.1 | 1003 |
| `transimp` | -3 dB bandwidth | kHz | 184 | 67.28 | 33.01 | 42.48 |
| `transimp` | Equivalent noise bandwidth | kHz | 239.1 | 94.91 | 46.7 | 49.34 |
| `transimp` | Attenuation at 25 kHz | dB | 0.07541 | 0.5549 | 1.959 | 1.031 |
| `noise` | Input-referred current noise, rms, 0.5-20 Hz | pA | 56.41 | 15.96 | 4.74 | 1.704 |
| `noise` | Signal-to-noise ratio | dB | 109.5 | 109.5 | 109.4 | 109.2 |
| `noise` | Dynamic range | dB | 112.5 | 112.5 | 112.4 | 112.2 |
| `dc_op` | Raw offset without mismatch | mV | -8.398e-10 | -8.398e-10 | -8.398e-10 | -8.398e-10 |
| `dc_op` | Supply current | uA | 148.1 | 148.1 | 148.1 | 148.1 |
| `dc_op` | Static power of the core | uW | 488.9 | 488.9 | 488.9 | 488.9 |
| `dc_op` | Output common-mode error | mV | -0.03029 | -0.03029 | -0.03029 | -0.03029 |
| `dc_op` | Voltage at the bias pin | V | 1.421 | 1.421 | 1.421 | 1.421 |
| `swing` | Differential output swing, peak-to-peak | V | 5.055 | 6.561 | 6.576 | 6.578 |
| `thd` | Total harmonic distortion | % | 1.08 | 0.2896 | 0.08413 | 0.02958 |
| `thd` | Differential output amplitude, peak-to-peak | V | 3.217 | 2.904 | 2.828 | 2.808 |
| `cmfb_tran` | Output common-mode error after 3 ms | mV | -0.03 | -0.03 | -0.03 | -0.03 |
| `cmfb_tran` | Common-mode ripple (shows an oscillation) | mV | 1.99e-08 | 1.99e-08 | 1.99e-08 | 1.99e-08 |
| `cmfb_tran` | Start-up time to 20 mV | us | 98.79 | 98.79 | 98.79 | 98.79 |
| `cmfb_tran` | Supply current | uA | 148.1 | 148.1 | 148.1 | 148.1 |
| `cm_loop` | CMFB loop gain at 0.1 Hz | dB | 86.72 | 86.72 | 86.72 | 86.72 |
| `cm_loop` | CMFB unity-gain frequency | kHz | 444.7 | 444.7 | 444.7 | 444.7 |
| `cm_loop` | CMFB phase margin | ° | 66.56 | 66.56 | 66.56 | 66.57 |
| `cm_latch_lo` | Output common-mode error, start at 0 V | mV | -0.03029 | -0.03029 | -0.03029 | -0.03029 |
| `cm_latch_lo` | Recovery time to 20 mV, start at 0 V | us | 20.1 | 20.1 | 20.1 | 20.1 |
| `cm_latch_lo` | Supply current after the recovery, start at 0 V | uA | 148.1 | 148.1 | 148.1 | 148.1 |
| `cm_latch_hi` | Output common-mode error, start at VDD | mV | -0.03028 | -0.03028 | -0.03028 | -0.03028 |
| `cm_latch_hi` | Recovery time to 20 mV, start at VDD | us | 20.74 | 20.74 | 20.74 | 20.74 |
| `cm_latch_hi` | Supply current after the recovery, start at VDD | uA | 148.1 | 148.1 | 148.1 | 148.1 |
| `tran_small` | Delay | ns | 898.9 | 2004 | 3985 | 4551 |
| `tran_small` | Rise time 10-90 % | ns | 1894 | 5186 | 1.057e+04 | 8053 |
| `tran_small` | Overshoot | % | 1.534e-09 | 1.635e-09 | 1.097e-08 | 0.28 |
| `tran_small` | Settling time 1 % | ns | 4102 | 1.112e+04 | 2.255e+04 | 1.403e+04 |
| `tran_large` | Positive slew rate | V/s | 1.427e+06 | 7.741e+05 | 3.770e+05 | 3.330e+05 |
| `tran_large` | Negative slew rate | V/s | 1.427e+06 | 7.741e+05 | 3.770e+05 | 3.330e+05 |
| `tran_large` | Rise time 10-90 % | ns | 1384 | 4722 | 1.031e+04 | 7982 |
| `tran_large` | Fall time 90-10 % | ns | 1384 | 4722 | 1.031e+04 | 7982 |
| `gain_tc` | Tempco per °C | ppm | 200 | 55.61 | 15.88 | 5.065 |
| `gain_tc` | Mean transimpedance per side | kΩ | 29.48 | 104.4 | 354.1 | 1003 |
| `icmr` | Lower limit | V | 0.5351 | 0.5351 | 0.5351 | 0.5351 |
| `icmr` | Upper limit | V | 2.385 | 2.385 | 2.385 | 2.385 |
| `icmr` | Margin around VDD/2 | mV | 735.4 | 735.4 | 735.4 | 735.4 |

## Results

Typ is the value at the typical condition. If the test uses more than one code, Typ is the range of the codes.
For a mismatch test (`mc`), Typ is the mean of the runs.

| Test | Value | Unit | Limit | Min | Typ | Max | Points | Profile | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `loop_gain` | Open-loop DC gain | dB | ≥ 75 | 102.6 | 121.1 | 128.3 | 180 | pvt | pass |
| `loop_gain` | Loop unity-gain frequency | kHz | – | 57.59 | 64.87 to 369.2 | 438.3 | 180 | pvt | info |
| `loop_gain` | Phase margin | ° | ≥ 50 | 55.09 | 58.83 to 76.82 | 79.02 | 180 | pvt | pass |
| `code_map` | Phase margin | ° | – | 17.94 | 17.94 to 82.72 | 82.72 | 16 | pvt | info |
| `transimp` | Transimpedance per side | kΩ | – | 27.6 | 29.48 to 1003 | 1008 | 180 | pvt | info |
| `transimp` | -3 dB bandwidth | kHz | ≥ 2.27 to ≤ 250 | 31.91 | 33.01 to 184 | 198.4 | 180 | pvt | pass |
| `transimp` | Equivalent noise bandwidth | kHz | ≥ 4 to ≤ 393 | 46.24 | 46.7 to 239.1 | 254 | 180 | pvt | pass |
| `transimp` | Attenuation at 25 kHz | dB | – | 0.05981 | 0.07541 to 1.959 | 2.073 | 180 | pvt | info |
| `noise` | Input-referred current noise, rms, 0.5-20 Hz | pA | ≤ 30 | 1.523 | 1.704 to 56.41 | 62.86 | 180 | pvt | **FAIL** (45 of 180) |
| `noise` | Signal-to-noise ratio | dB | ≥ 70 | 108.5 | 109.2 to 109.5 | 110.4 | 180 | pvt | pass |
| `noise` | Dynamic range | dB | ≥ 100 | 111.5 | 112.2 to 112.5 | 113.4 | 180 | pvt | pass |
| `dc_op` | Raw offset without mismatch | mV | – | -1.529e-09 | -8.398e-10 | 2.499e-09 | 45 | pvt | info |
| `dc_op` | Supply current | uA | – | 136.1 | 148.1 | 157.8 | 45 | pvt | info |
| `dc_op` | Static power of the core | uW | ≤ 1500 | 408.3 | 488.9 | 567.9 | 45 | pvt | pass |
| `dc_op` | Output common-mode error | mV | – | -0.4232 | -0.03029 | 0.006343 | 45 | pvt | info |
| `dc_op` | Voltage at the bias pin | V | – | 1.322 | 1.421 | 1.524 | 45 | pvt | info |
| `swing` | Differential output swing, peak-to-peak | V | ≥ 2.4 | 1.072 | 5.055 to 6.578 | 7.181 | 180 | pvt | **FAIL** (10 of 180) |
| `thd` | Total harmonic distortion | % | ≤ 2 | 0.002329 | 0.02958 to 1.08 | 2.702 | 180 | pvt | **FAIL** (4 of 180) |
| `thd` | Differential output amplitude, peak-to-peak | V | – | 2.804 | 2.808 to 3.217 | 3.355 | 180 | pvt | info |
| `cmfb_tran` | Output common-mode error after 3 ms | mV | ≥ -50 to ≤ 50 | -0.423 | -0.03 | 0.006 | 45 | pvt | pass |
| `cmfb_tran` | Common-mode ripple (shows an oscillation) | mV | – | 1.056e-08 | 1.99e-08 | 2.828e-08 | 45 | pvt | info |
| `cmfb_tran` | Start-up time to 20 mV | us | – | 98.66 | 98.79 | 102.6 | 45 | pvt | info |
| `cmfb_tran` | Supply current | uA | ≥ 80 to ≤ 300 | 136.1 | 148.1 | 157.8 | 45 | pvt | pass |
| `cm_loop` | CMFB loop gain at 0.1 Hz | dB | – | 77.67 | 86.72 | 90.02 | 180 | pvt | info |
| `cm_loop` | CMFB unity-gain frequency | kHz | – | 375.6 | 444.7 | 543.7 | 180 | pvt | info |
| `cm_loop` | CMFB phase margin | ° | ≥ 45 | 65.08 | 66.56 to 66.57 | 67.57 | 180 | pvt | pass |
| `cm_latch_lo` | Output common-mode error, start at 0 V | mV | ≥ -50 to ≤ 50 | -0.4232 | -0.03029 | 0.006343 | 45 | pvt | pass |
| `cm_latch_lo` | Recovery time to 20 mV, start at 0 V | us | – | 15.88 | 20.1 | 23.17 | 45 | pvt | info |
| `cm_latch_lo` | Supply current after the recovery, start at 0 V | uA | ≥ 80 to ≤ 300 | 136.1 | 148.1 | 157.8 | 45 | pvt | pass |
| `cm_latch_hi` | Output common-mode error, start at VDD | mV | ≥ -50 to ≤ 50 | -0.4232 | -0.03028 | 0.006343 | 45 | pvt | pass |
| `cm_latch_hi` | Recovery time to 20 mV, start at VDD | us | – | 13.26 | 20.74 | 29.17 | 45 | pvt | info |
| `cm_latch_hi` | Supply current after the recovery, start at VDD | uA | ≥ 80 to ≤ 300 | 136.1 | 148.1 | 157.8 | 45 | pvt | pass |
| `tran_small` | Delay | ns | – | 828.8 | 898.9 to 4551 | 4749 | 180 | pvt | info |
| `tran_small` | Rise time 10-90 % | ns | – | 1741 | 1894 to 1.057e+04 | 1.093e+04 | 180 | pvt | info |
| `tran_small` | Overshoot | % | – | 1.849e-10 | 1.534e-09 to 0.28 | 1.041 | 180 | pvt | info |
| `tran_small` | Settling time 1 % | ns | – | 3631 | 4102 to 2.255e+04 | 2.329e+04 | 180 | pvt | info |
| `tran_large` | Positive slew rate | V/s | – | 3.240e+05 | 3.330e+05 to 1.427e+06 | 1.444e+06 | 180 | pvt | info |
| `tran_large` | Negative slew rate | V/s | – | 3.240e+05 | 3.330e+05 to 1.427e+06 | 1.444e+06 | 180 | pvt | info |
| `tran_large` | Rise time 10-90 % | ns | – | 1370 | 1384 to 1.031e+04 | 1.053e+04 | 180 | pvt | info |
| `tran_large` | Fall time 90-10 % | ns | – | 1370 | 1384 to 1.031e+04 | 1.053e+04 | 180 | pvt | info |
| `gain_tc` | Tempco per °C | ppm | – | -412.8 | 5.065 to 200 | 303 | 180 | pvt | info |
| `gain_tc` | Mean transimpedance per side | kΩ | – | 27.6 | 29.48 to 1003 | 1008 | 180 | pvt | info |
| `icmr` | Lower limit | V | – | 0.3177 | 0.5351 | 0.7232 | 45 | pvt | info |
| `icmr` | Upper limit | V | – | 1.88 | 2.385 | 2.85 | 45 | pvt | info |
| `icmr` | Margin around VDD/2 | mV | ≥ 0 | 379.8 | 735.4 | 1050 | 45 | pvt | pass |
| `mc_cmrr` | CMRR at 10 Hz | dB | – | 75.81 | 89.12 | 142.7 | 200 | mc | info |
| `mc_cmrr` | CMRR at 1 kHz | dB | – | 74.44 | 87.21 | 125 | 200 | mc | info |
| `mc_cmrr` | CMRR at 100 kHz | dB | – | 37.15 | 50.18 | 75.82 | 200 | mc | info |
| `mc_psrr` | PSRR at 10 Hz | dB | – | 82.21 | 97 | 135 | 200 | mc | info |
| `mc_psrr` | PSRR at 1 kHz | dB | – | 80.86 | 95.35 | 123.2 | 200 | mc | info |
| `mc_psrr` | PSRR at 100 kHz | dB | – | 42.91 | 56.75 | 90.57 | 200 | mc | info |
| `mc_offset` | Raw offset | mV | – | -4.088 | 0.05239 | 3.972 | 200 | mc | info |
| `mc_vocm` | Output common-mode error | mV | ≥ -50 to ≤ 50 | -22.76 | -0.07811 | 23.94 | 200 | mc | pass |

## Worst case of each limit

| Value | Worst | Unit | Condition |
| --- | --- | --- | --- |
| Open-loop DC gain (minimum) | 102.6 | dB | corner sf, cpd 7.5e-11, rfsel 0, temperature 85, vdd 3.0 |
| Phase margin (minimum) | 55.09 | ° | corner ss, cpd 7.5e-11, rfsel 0, temperature 85, vdd 3.0 |
| -3 dB bandwidth (minimum) | 31.91 | kHz | corner ss, rfsel 2, temperature -40, vdd 3.0 |
| -3 dB bandwidth (maximum) | 198.4 | kHz | corner ff, rfsel 0, temperature 85, vdd 3.6 |
| Equivalent noise bandwidth (minimum) | 46.24 | kHz | corner ss, rfsel 2, temperature -40, vdd 3.0 |
| Equivalent noise bandwidth (maximum) | 254 | kHz | corner ff, rfsel 0, temperature -40, vdd 3.6 |
| Input-referred current noise, rms, 0.5-20 Hz (maximum) | 62.86 | pA | corner ff, rfsel 0, temperature 85, vdd 3.6 |
| Signal-to-noise ratio (minimum) | 108.5 | dB | corner sf, rfsel 3, temperature 85, vdd 3.6 |
| Dynamic range (minimum) | 111.5 | dB | corner sf, rfsel 3, temperature 85, vdd 3.6 |
| Static power of the core (maximum) | 567.9 | uW | corner ff, temperature 85, vdd 3.6 |
| Differential output swing, peak-to-peak (minimum) | 1.072 | V | corner ss, rfsel 0, temperature -40, vdd 3.0 |
| Total harmonic distortion (maximum) | 2.702 | % | corner ss, rfsel 0, temperature -40, vdd 3.0, vpp 2.8 |
| Output common-mode error after 3 ms (minimum) | -0.423 | mV | corner sf, temperature -40, vdd 3.0 |
| Output common-mode error after 3 ms (maximum) | 0.006 | mV | corner ff, temperature 85, vdd 3.6 |
| Supply current (minimum) | 136.1 | uA | corner ss, temperature -40, vdd 3.0 |
| Supply current (maximum) | 157.8 | uA | corner ff, temperature 85, vdd 3.6 |
| CMFB phase margin (minimum) | 65.08 | ° | corner ss, cpd 7.5e-11, rfsel 0, temperature 85, vdd 3.0 |
| Output common-mode error, start at 0 V (minimum) | -0.4232 | mV | corner sf, temperature -40, vdd 3.0, vstart 0 |
| Output common-mode error, start at 0 V (maximum) | 0.006343 | mV | corner ff, temperature 85, vdd 3.6, vstart 0 |
| Supply current after the recovery, start at 0 V (minimum) | 136.1 | uA | corner ss, temperature -40, vdd 3.0, vstart 0 |
| Supply current after the recovery, start at 0 V (maximum) | 157.8 | uA | corner ff, temperature 85, vdd 3.6, vstart 0 |
| Output common-mode error, start at VDD (minimum) | -0.4232 | mV | corner sf, temperature -40, vdd 3.0, vstart 1 |
| Output common-mode error, start at VDD (maximum) | 0.006343 | mV | corner ff, temperature 85, vdd 3.6, vstart 1 |
| Supply current after the recovery, start at VDD (minimum) | 136.1 | uA | corner ss, temperature -40, vdd 3.0, vstart 1 |
| Supply current after the recovery, start at VDD (maximum) | 157.8 | uA | corner ff, temperature 85, vdd 3.6, vstart 1 |
| Margin around VDD/2 (minimum) | 379.8 | mV | corner sf, temperature -40, vdd 3.0 |
| Output common-mode error (minimum) | -22.76 | mV | corner tt_mm, temperature 27 |
| Output common-mode error (maximum) | 23.94 | mV | corner tt_mm, temperature 27 |

## Results for each code

Each cell gives the minimum and the maximum over the conditions.

| Value | Unit | rfsel=0 | rfsel=1 | rfsel=2 | rfsel=3 |
| --- | --- | --- | --- | --- | --- |
| Open-loop DC gain | dB | 102.6 to 128.3 | 102.6 to 128.3 | 102.6 to 128.3 | 102.6 to 128.3 |
| Loop unity-gain frequency | kHz | 323.1 to 438.3 | 232.2 to 318.4 | 145.9 to 201.3 | 57.59 to 76.41 |
| Phase margin | ° | 55.09 to 62.74 | 63.58 to 72.46 | 74.59 to 79.02 | 61.49 to 67.63 |
| Transimpedance per side | kΩ | 27.6 to 33.89 | 102.5 to 108.8 | 352.2 to 358.6 | 1001 to 1008 |
| -3 dB bandwidth | kHz | 145.9 to 198.4 | 61.71 to 69.48 | 31.91 to 33.57 | 41.11 to 43.29 |
| Equivalent noise bandwidth | kHz | 215.9 to 254 | 92.61 to 96.52 | 46.24 to 46.98 | 49.14 to 49.5 |
| Attenuation at 25 kHz | dB | 0.05981 to 0.1298 | 0.517 to 0.6621 | 1.902 to 2.073 | 0.8769 to 1.21 |
| Input-referred current noise, rms, 0.5-20 Hz | pA | 44.39 to 62.86 | 13.86 to 17.46 | 4.22 to 5.164 | 1.523 to 1.854 |
| Signal-to-noise ratio | dB | 108.7 to 110.4 | 108.7 to 110.4 | 108.7 to 110.3 | 108.5 to 110.2 |
| Dynamic range | dB | 111.8 to 113.4 | 111.7 to 113.4 | 111.7 to 113.4 | 111.5 to 113.2 |
| Differential output swing, peak-to-peak | V | 1.072 to 7.123 | 5.947 to 7.169 | 5.971 to 7.177 | 5.975 to 7.181 |
| Total harmonic distortion | % | 0.154 to 2.702 | 0.02647 to 0.8047 | 0.006826 to 0.2407 | 0.002329 to 0.08527 |
| Differential output amplitude, peak-to-peak | V | 3.099 to 3.355 | 2.873 to 2.94 | 2.819 to 2.838 | 2.804 to 2.811 |
| CMFB loop gain at 0.1 Hz | dB | 77.67 to 90.02 | 77.67 to 90.02 | 77.67 to 90.02 | 77.67 to 90.02 |
| CMFB unity-gain frequency | kHz | 375.6 to 543.7 | 375.6 to 543.7 | 375.6 to 543.7 | 375.6 to 543.7 |
| CMFB phase margin | ° | 65.08 to 67.56 | 65.09 to 67.56 | 65.09 to 67.56 | 65.1 to 67.57 |
| Delay | ns | 828.8 to 979.9 | 1944 to 2064 | 3906 to 4067 | 4328 to 4749 |
| Rise time 10-90 % | ns | 1741 to 2390 | 5019 to 5639 | 1.039e+04 to 1.093e+04 | 7898 to 8349 |
| Overshoot | % | 1.849e-10 to 4.586e-09 | 1.291e-09 to 1.179e-08 | 1.91e-10 to 1.598e-08 | 0.000653 to 1.041 |
| Settling time 1 % | ns | 3631 to 5268 | 1.075e+04 to 1.210e+04 | 2.217e+04 to 2.329e+04 | 1.295e+04 to 1.810e+04 |
| Positive slew rate | V/s | 1.408e+06 to 1.444e+06 | 7.488e+05 to 8.037e+05 | 3.701e+05 to 3.857e+05 | 3.240e+05 to 3.445e+05 |
| Negative slew rate | V/s | 1.408e+06 to 1.444e+06 | 7.488e+05 to 8.037e+05 | 3.701e+05 to 3.857e+05 | 3.240e+05 to 3.445e+05 |
| Rise time 10-90 % | ns | 1370 to 1401 | 4620 to 4856 | 1.012e+04 to 1.053e+04 | 7809 to 8298 |
| Fall time 90-10 % | ns | 1370 to 1401 | 4620 to 4856 | 1.012e+04 to 1.053e+04 | 7809 to 8298 |
| Tempco per °C | ppm | -412.8 to 303 | -134 to 86.25 | -39.83 to 26.61 | -12.81 to 10.77 |
| Mean transimpedance per side | kΩ | 27.6 to 33.77 | 102.5 to 108.8 | 352.2 to 358.5 | 1001 to 1008 |

| Value | Unit | rfsel=0 cfsel=0 | rfsel=1 cfsel=0 | rfsel=2 cfsel=0 | rfsel=3 cfsel=0 | rfsel=0 cfsel=1 | rfsel=1 cfsel=1 | rfsel=2 cfsel=1 | rfsel=3 cfsel=1 | rfsel=0 cfsel=2 | rfsel=1 cfsel=2 | rfsel=2 cfsel=2 | rfsel=3 cfsel=2 | rfsel=0 cfsel=3 | rfsel=1 cfsel=3 | rfsel=2 cfsel=3 | rfsel=3 cfsel=3 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Phase margin | ° | 17.94 | 26.96 | 44.36 | 64.18 | 38.87 | 60.27 | 76.82 | 82.72 | 51.11 | 68.82 | 76.51 | 78.75 | 58.83 | 71.18 | 75.39 | 76.56 |

## Mismatch

| Value | Unit | Runs | Mean | Sigma | Min | Max |
| --- | --- | --- | --- | --- | --- | --- |
| CMRR at 10 Hz | dB | 200 | 89.12 | 10.39 | 75.81 | 142.7 |
| CMRR at 1 kHz | dB | 200 | 87.21 | 8.689 | 74.44 | 125 |
| CMRR at 100 kHz | dB | 200 | 50.18 | 6.745 | 37.15 | 75.82 |
| PSRR at 10 Hz | dB | 200 | 97 | 8.386 | 82.21 | 135 |
| PSRR at 1 kHz | dB | 200 | 95.35 | 7.523 | 80.86 | 123.2 |
| PSRR at 100 kHz | dB | 200 | 56.75 | 7.753 | 42.91 | 90.57 |
| Raw offset | mV | 200 | 0.05239 | 1.36 | -4.088 | 3.972 |
| Output common-mode error | mV | 200 | -0.07811 | 7.068 | -22.76 | 23.94 |

## Tests

- `loop_gain`: Loop gain with CPD = 75 pF; paired RF/CF codes. Run `RUN_2027-01-01_21-41-36`, schematic.
- `code_map`: Information: phase margin of every RF/CF pair, CPD = 75 pF, typical corner. Run `RUN_2027-01-01_21-41-36`, schematic.
- `transimp`: Differential AC current input; RF_EFF is half of the differential gain. Run `RUN_2027-01-01_21-41-36`, schematic.
- `noise`: Input current noise 0.5-20 Hz, no chopper; SNR and DR at 2.8 Vpp. Run `RUN_2027-01-01_21-41-36`, schematic.
- `dc_op`: Zero input current. Run `RUN_2027-01-01_21-36-14`, schematic.
- `swing`: Differential swing at 1 dB gain compression. Run `RUN_2027-01-01_22-23-19`, schematic.
- `thd`: 20 Hz sine, 2.8 Vpp differential, ideal CMFB. Run `RUN_2027-01-01_21-41-36`, schematic.
- `cmfb_tran`: Power-up with the continuous-time CMFB. Run `RUN_2027-01-01_21-36-14`, schematic.
- `cm_loop`: Loop gain of the CMFB loop with CPD = 75 pF; paired RF/CF codes. Run `RUN_2027-01-01_21-36-14`, schematic.
- `cm_latch_lo`: Both outputs start at 0 V and must return to VCM. Run `RUN_2027-01-01_21-41-36`, schematic.
- `cm_latch_hi`: Both outputs start at VDD and must return to VCM. Run `RUN_2027-01-01_21-41-36`, schematic.
- `tran_small`: Information: 100 mV differential step. Run `RUN_2027-01-01_21-41-36`, schematic.
- `tran_large`: Information: 2.4 V differential step. Run `RUN_2027-01-01_21-41-36`, schematic.
- `gain_tc`: Information: slope over 10 °C around each temperature. Run `RUN_2027-01-01_21-41-36`, schematic.
- `icmr`: Range of VCM that the output follows within 20 mV; MARGIN is the distance from VDD/2. Run `RUN_2027-01-01_21-36-14`, schematic.
- `mc_cmrr`: Information: VCM to differential output; zero mismatch gives an infinite result. Run `RUN_2027-01-01_21-11-21`, schematic.
- `mc_psrr`: Information: VDD to differential output; zero mismatch gives an infinite result. Run `RUN_2027-01-01_21-11-21`, schematic.
- `mc_offset`: Information: the chopper is not in the core yet. Run `RUN_2027-01-01_21-11-21`, schematic.
- `mc_vocm`: Output common-mode error with mismatch. Run `RUN_2027-01-01_21-11-21`, schematic.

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

![Common-mode loop](img/cm_loop_CM_PM_vs_temperature.png)

![Common-mode range](img/icmr_MARGIN_vs_temperature.png)
