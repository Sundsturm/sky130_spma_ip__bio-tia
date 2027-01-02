# TIA core with continuous-time CMFB

`tia_core_ct` is [`tia_core`](../tia_core/README.md) with a different common-mode feedback (CMFB).
`tia_core` has a switched-capacitor (SC) CMFB. `tia_core_ct` has the continuous-time (CT) CMFB of Fig. 2 in the proposal: an RC sense network and a five-transistor (5T) OTA.

**Result: the CT-CMFB is feasible, but not as Fig. 2 shows it.** The common-mode loop of Fig. 2 is unstable. One resistor and one capacitor at the output of the 5T OTA correct this.
With this change, the cell meets all limits that `tia_core` meets. It does not meet the same three limits that `tia_core` does not meet. Refer to [Comparison](#comparison-with-the-sc-cmfb).

A version with much lower power (28.8 µW) is in [`tia_core_ct_lp`](../tia_core_ct_lp/README.md).

**NOTE:** The results are from before the switch of the 25 kΩ tap in `2-bit_rheostat` changed from 1 unit to 4 units. Refer to [Rheostat switch](../tia_core_ct_lp/README.md#rheostat-switch).

| Item | Status |
| --- | --- |
| Schematic | Complete |
| Simulation of the schematic | [CACE results](cace/README.md), [Bode plots](bode/README.md), [transient plots](tran/README.md) |
| Layout, DRC and LVS | TBA |
| Simulation with parasitics | TBA |

![Schematic of tia_core_ct](img/schematic.png)

## Files

| File | Contents |
| --- | --- |
| [`schematics/tia_core_ct.sch`](../../schematics/tia_core_ct.sch) | Schematic |
| [`cace/tia_core_ct.yaml`](../../cace/tia_core_ct.yaml) | Test conditions and limits |
| [`cace/templates/tia_core_ct/`](../../cace/templates/tia_core_ct) | Testbenches |
| [`cace/README.md`](cace/README.md) | Results |
| `report.html` | This page and the results in one file |

## Pins

The pins are the same as the pins of `tia_core`, but there are no clock pins.

| Pin | Direction | Function |
| --- | --- | --- |
| VDD, VSS | Supply | 3.0 V to 3.6 V, and ground |
| VB4 | Input | Bias input. An external source supplies 1 µA into this pin |
| INN, INP | Input | Amplifier inputs |
| OUTP, OUTN | Output | Amplifier outputs |
| VCM | Input | Common-mode reference, VDD/2 |

The feedback codes are the same as the [codes of `tia_core`](../tia_core/README.md#feedback-codes).

## Circuit

RCP and RCN measure the output common mode (VCMS). The 5T OTA compares VCMS with VCM. Its output (VCMFB) drives the gates of M15 and M16.
If the output common mode increases, the current of M23 decreases and VCMFB decreases. M15 and M16 then sink less current, and the outputs decrease.

| Part | Size | Function |
| --- | --- | --- |
| M21 | PMOS 3.75/4, 2 units | Tail, 2 µA, gate on VB1T |
| M22, M23 | PMOS 2.3/4, 1 unit | Input pair: VCM and VCMS |
| M24, M25 | NMOS 1.45/4, 1 unit | Mirror load. Same size as M26, thus VCMFB is almost equal to VB4 |
| R24, R25 | 0.35/38 | Source resistors of the mirror. Same size as R9 |
| RCP, RCN | 0.35/175, 1 MΩ | Sense resistors |
| CCP, CCN | 22.2 × 22.2 µm, 1 pF | Bypass capacitors of the sense resistors |
| RK | 0.35/30, 171 kΩ | Compensation resistor, not in Fig. 2 |
| CK | 8 × 22.2 × 22.2 µm, 8 pF | Compensation capacitor, not in Fig. 2 |

Other changes from `tia_core`:

- The SC network, its clock pins and the injection branch (M21, M22, M43, M44 and their resistors) are removed. The names M21 and M22 now identify parts of the 5T OTA.
- M5, M6, R3 and R4 have 9 units and not 4. They supply the full current of 9 µA.
- The gates of M15 and M16 connect to VCMFB and not to VB4.

## Stability of the common-mode loop

The output of the 5T OTA has a high impedance. It adds a second low-frequency pole to the pole of the Miller capacitors. CCP and CCN cannot correct this.

| Version | Condition | DC gain | Unity-gain frequency | Phase margin | Result |
| --- | --- | --- | --- | --- | --- |
| A: Fig. 2, pair 4.6/2 | tt, 27 °C, 3.3 V | 83 dB | 1.78 MHz | approximately −20° | Unstable |
| B: with RK and CK, pair 2.3/4 | tt, 27 °C, 3.3 V | 86.7 dB | 445 kHz | 66.6° | Used |
| B: with RK and CK, pair 2.3/4 | All PVT corners, all code pairs | 77.7 dB to 90.0 dB | 376 kHz to 544 kHz | 65.1° to 67.6° | Used |

Three other checks agree with these values:

- A loop probe at the gate of M23 gives 86.7 dB, 446 kHz and 66.6°.
- A 10 mV step on VCM gives one overshoot of 15 % and then no oscillation.
- The ripple after the power-up is less than 1 nV at all PVT corners.

**Latch.** The outputs start at 0 V or at VDD (`cm_latch_lo`, `cm_latch_hi`). They return to VCM within 30 µs at all 45 PVT corners.
An extra test, not in CACE, holds the two outputs at opposite supply rails and then releases them. The circuit recovers in all 20 cases: 7 corners with 2 codes, and 3 of these corners with the inputs also held at opposite rails.

## Comparison with the SC-CMFB

The values are for 5 corners, 3 supplies and 3 temperatures, or for 200 mismatch runs at tt. The limits are the same for the two cells.

| Value | Limit | SC (`tia_core`) | CT (`tia_core_ct`) |
| --- | --- | --- | --- |
| Limits met | – | 10 of 13 | 16 of 19 |
| Open-loop DC gain, minimum | ≥ 75 dB | 103.4 dB | 102.6 dB |
| Phase margin of the signal loop, minimum | ≥ 50° | 54.97° | 55.09° |
| Input noise, 0.5 Hz to 20 Hz, maximum | ≤ 30 pA | 63.36 pA, **45 of 180 fail** | 62.86 pA, **45 of 180 fail** |
| Output swing, minimum | ≥ 2.4 V | 1.081 V, **10 of 180 fail** | 1.072 V, **10 of 180 fail** |
| Distortion, maximum | ≤ 2 % | 2.705 %, **4 of 180 fail** | 2.702 %, **4 of 180 fail** |
| Supply current | – | 136.6 µA to 158.6 µA | 136.1 µA to 157.8 µA |
| Input common-mode margin, minimum | ≥ 0 mV | 68.55 mV (ideal CMFB) | 379.8 mV |
| Output common-mode error, no mismatch | ±50 mV | −13.8 mV to 3.2 mV | −0.42 mV to 0.01 mV |
| Output common-mode error, mismatch | ±50 mV | Not measured | −22.8 mV to 23.9 mV, σ = 7.1 mV |
| Common-mode ripple, maximum | – | 2.6 mV at the CMFB clock | Less than 1 nV |
| Start-up time, maximum | – | 1240 µs | 103 µs |
| Raw offset, σ | – | 1.32 mV | 1.36 mV |
| CMRR at 10 Hz, mean | – | 88.7 dB | 89.1 dB |
| PSRR at 10 Hz, mean | – | 94.0 dB | 97.0 dB |
| Common-mode loop, typical | – | 32.8 dB, 190 kHz, 85° (sizing note) | 86.7 dB, 445 kHz, 66.6° |
| Clock pins | – | 4 | 0 |
| Device area, estimate | – | 12 240 µm² | 15 170 µm² (+24 %) |

The three limits that fail are the same in the two cells, and they fail by almost the same quantity. Thus the CMFB type is not the cause.

### Criteria

| Criterion | Result |
| --- | --- |
| Phase margin of the common-mode loop ≥ 60° at tt and ≥ 45° at all corners | Met: 66.6° and 65.1° |
| No latch and no oscillation | Met |
| Output common-mode error in ±50 mV | Met: ±0.5 mV without mismatch, ±24 mV with mismatch |
| No failure of a limit that the SC version meets | Met |
| Not clearly worse for the limits that the SC version does not meet | Met: the minimum swing is 9 mV smaller. Noise and distortion are slightly better |

### Selection

| Use the CT-CMFB if | Use the SC-CMFB if |
| --- | --- |
| The cell must operate without a clock | The area is more important. CK is the main cause of the larger area |
| A ripple at the clock frequency is a problem | The clock is available at all times |
| The start-up time is important | |

## Limits of the comparison

- Most of the SC results use an **ideal** CMFB, because the clocked circuit has no static operating point. Only the power-up tests and the LED plot use the clocks. All CT results use the real circuit. This difference is an advantage for the SC version.
- M5, M6 and the injection branch are also different. Thus the CMFB is not the only cause of the small differences in gain and noise.
- The values of the SC common-mode loop come from the sizing note and not from CACE.
- The mismatch runs are at tt and 27 °C only. CACE does not measure the common-mode error of the SC version with mismatch.
- The area is the sum of W × L of the MOS devices, the MIM capacitors and the resistors. It is not a layout area.
- The limits of the results of [`tia_core`](../tia_core/README.md#limits-of-the-results) also apply.

## Testbenches

The testbenches are the same as the [testbenches of `tia_core`](../tia_core/README.md#testbenches), without the clocks and without the ideal CMFB. Three tests are new.

![Testbench](img/testbench.png)

| Testbench | Measurement |
| --- | --- |
| `cm_loop` | Gain, unity-gain frequency and phase margin of the common-mode loop |
| `cm_latch` | Recovery of the outputs from 0 V and from VDD |
| `dc_op` (`mc_vocm`) | Output common-mode error with mismatch |
| `cmfb_tran` | Power-up. The ripple value shows an oscillation |

`cm_loop` does not open the loop. It puts an AC current into VCMFB and measures the impedance two times: with the loop closed, and with VCMS held constant. The loop gain is T = Z(VCMS constant) / Z(closed) − 1.

`power_up`, `cmfb_tran`, `cm_latch` and `swing` use `method=gear` and `reltol=1e-4`.
With the default tolerance, ngspice sometimes stops, or finds a state that is not physically possible. One such state has a node at more than 1 GV in the model of the feedback resistor.

## Run the tests

```sh
scripts/characterize.py tia_core_ct                # typical point, all codes
scripts/characterize.py tia_core_ct --profile pvt  # 5 corners, 3 supplies, 3 temperatures
scripts/characterize.py tia_core_ct --profile mc   # 200 mismatch runs
scripts/characterize.py tia_core_ct --bode         # Bode plots of all 16 codes, ideal R and C
scripts/characterize.py tia_core_ct --tran         # transient plots: light to voltage, power-up
```

Do not run two cells at the same time. They use the same directory for the start values.

The testbenches `tb_tia_core_ct_bode.sch`, `tb_tia_core_ct_ppg.sch`, `tb_tia_core_ct_led.sch` and `tb_tia_core_ct_tran.sch` in `testbenches/xschem` have launchers and graphs.
To use them, refer to [Examine the plots in xschem](../tia_core/README.md#examine-the-plots-in-xschem).
