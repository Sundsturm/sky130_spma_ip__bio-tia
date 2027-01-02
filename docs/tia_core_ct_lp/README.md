# TIA core with continuous-time CMFB, low power

`tia_core_ct_lp` is [`tia_core_ct`](../tia_core_ct/README.md) with smaller currents. The circuit is the same, but the cascode has two [choppers](../chopper/README.md). A third chopper, the input chopper, stands in front of the core.

**Result: the typical power is 28.8 µW (`tia_core_ct`: 489 µW). This is less than the target of 30 µW.**
With the chopper clock, the cell meets all limits of the proposal at the corners that were checked. Without the clock, the noise does not meet its limit with R_F = 25 kΩ.

The target applies to the typical condition (tt, 27 °C, 3.3 V). The power is 33.2 µW at the worst corner (ff, 85 °C, 3.6 V).

| Item | Status |
| --- | --- |
| Schematic | Complete |
| Simulation of the schematic | [CACE results](cace/README.md), [Bode plots](bode/README.md), [transient plots](tran/README.md) |
| Layout, DRC and LVS | TBA |
| Simulation with parasitics | TBA |

![Schematic of tia_core_ct_lp](img/schematic.png)

## Pins

The pins are the same as the pins of `tia_core_ct`, with one more pin.

| Pin | Direction | Function |
| --- | --- | --- |
| VDD, VSS | Supply | 3.0 V to 3.6 V, and ground |
| VB4 | Input | Bias input. An external source supplies 0.5 µA. The cell divides this current by three |
| INN, INP | Input | Amplifier inputs. Connect them to the outputs of the input chopper |
| OUTP, OUTN | Output | Amplifier outputs |
| VCM | Input | Common-mode reference, VDD/2 |
| CHOP | Input | Chopper clock, 25 kHz, 0 V to VDD. The input chopper must use the same clock |

**The cell must have the clock.** Without it, the noise with R_F = 25 kΩ is 104 pA at the typical condition. The limit is 30 pA.

## Comparison with `tia_core_ct`

The values of `tia_core_ct` are for 5 corners, 3 supplies and 3 temperatures, or for 200 mismatch runs at tt.
The values of `tia_core_ct_lp` are from the final sizes at the worst corners of an earlier full corner run. Rows with (1) are from that earlier run. Refer to [Verification](#verification).

| Value | Limit | `tia_core_ct` | `tia_core_ct_lp` |
| --- | --- | --- | --- |
| Power, typical | – | 489 µW | **28.8 µW** |
| Power, corners | – | 408 µW to 568 µW | 24.6 µW to 33.2 µW |
| Phase margin of the signal loop, minimum | ≥ 50° | 55.1° | 55.4° |
| Phase margin of the common-mode loop, minimum | ≥ 45° | 65.1° | 65.0° |
| Open-loop DC gain, minimum | ≥ 75 dB | 102.6 dB | 92.4 dB |
| Bandwidth (1) | 2.27 kHz to 250 kHz | Minimum 31.9 kHz | 33.1 kHz to 189 kHz |
| Input noise with the clock, maximum | ≤ 30 pA | Typical only: 3.3 pA | 10.2 pA |
| Input noise without the clock, maximum | ≤ 30 pA | 62.9 pA, **45 of 180 fail** | 117 pA, **fails with 25 kΩ** |
| Output swing, minimum | ≥ 2.4 V | 1.072 V, **10 of 180 fail** (2) | 5.77 V |
| Distortion, maximum | ≤ 2 % | 2.702 %, **4 of 180 fail** (2) | 0.81 % |
| Input common-mode margin, minimum | ≥ 0 mV | 380 mV | 391 mV |
| Output common-mode error, mismatch (1) | ±50 mV | −22.8 mV to 23.9 mV | −15.5 mV to 21.0 mV |
| Offset without the clock, σ (1) | – | 1.36 mV | 1.63 mV |
| Offset with the clock, maximum (1) | ≤ 1 mV | Not measured | 0.50 mV, σ = 0.16 mV |
| CMRR at 100 kHz, minimum, mismatch (1) | – | – | 24.8 dB |
| Slew rate, minimum | – | 0.32 V/µs | 0.26 V/µs |
| Start-up time, maximum | – | 103 µs | 140 µs |
| Device area, estimate | – | 15 170 µm² | 9 870 µm² (−35 %) |

(2) This result is from before the change of the rheostat switch. Refer to [Rheostat switch](#rheostat-switch).

## What the lower power costs

- **Noise.** The noise with the clock is 8.8 pA at the typical condition. `tia_core_ct` has 3.3 pA. It stays near one third of the limit.
- **Gain.** The minimum DC gain decreases by 10 dB. It stays 17 dB above the limit.
- **CMRR at 100 kHz.** The minimum with mismatch is 24.8 dB. The 97.6 µW version had 34.0 dB. The proposal gives no limit.
- **Clock.** The cell does not operate correctly without the chopper clock.
- **Ripple.** The offset of the amplifier becomes a ripple at 25 kHz. With R_F = 1 MΩ it is up to 213 mV peak-to-peak. The next stage must filter it, or sample at the same point of each clock period.

## Rheostat switch

The first versions did not meet the limits for swing and distortion at 3.0 V. The cause was not the amplifier. The switch of the 25 kΩ tap in [`2-bit_rheostat`](../2-bit_rheostat/cace/README.md) was too small for the signal current.
The switch `x1` now has 4 units (before: 1 unit). At ss, −40 °C and 3.0 V, the swing increases from 1.07 V to 5.82 V, and the distortion decreases from 2.70 % to 0.81 %.

`tia_core` and `tia_core_ct` use the same rheostat. Their results, and the results of the rheostat, are from before this change.

## Changes from `tia_core_ct`

| Part | `tia_core_ct` | `tia_core_ct_lp` | Reason |
| --- | --- | --- | --- |
| M26, R9 | 1 unit | 3 units | Divides the 0.5 µA at VB4. The unit current is 0.167 µA |
| M27, M28 | 6 units | 4 units | Less current |
| M5, M6, M15, M16, R3 to R6 | 9 units | 6 units | Less current |
| M7, M8, M13, M14 | 6 units | 4 units | Less current |
| Bias mirrors | L = 4 µm | L = 12 µm | The supply current changes less with mismatch. M15, M16, M24 and M25 keep 4 µm |
| M17, M19 | 5.4/0.8, 8 units | 5/0.8, 5 units | Output current |
| M18, M20 | 1.95/0.8, 8 units | 1.8/0.8, 5 units | The same reason |
| M9 to M12, M37 to M42 | – | New sizes | Set the output current |
| CZ1 to CZ4 | 4 pF each | 1 pF each | Phase margin with R_F = 1 MΩ |
| RZ1, RZ2 | 1.41/7.84 | 0.35/83 | Phase margin with a small output current |
| CK | 8 pF | 8 pF | Phase margin of the common-mode loop |
| RK | 0.35/30 | 2 × 0.35/38 in parallel | The same reason |
| xCHU, xCHL | – | Choppers in the cascode | Move the offset and the 1/f noise to 25 kHz |

## Units for the layout

Devices that must match have the same unit. Only the number of units is different.

| Group | Unit (W/L, µm) | Number of units |
| --- | --- | --- |
| Input pair, PMOS: M1, M2 | 13.7/2, 2 fingers | 4, 4 |
| Input pair, NMOS: M3, M4 | 5/4 | 4, 4 |
| PMOS mirror on VB1: M5, M6, M30, M34, M45 | 3.8/12 | 6, 6, 1, 1, 1 |
| PMOS mirror on VB1T: M27, M42, M21, M48 | 3.8/12 | 4, 3, 2, 1 |
| NMOS mirror on VB4: M26, M29, M31 | 1.5/12 | 3, 1, 1 |
| NMOS mirror on VB4T: M28, M39, M46, M47 | 1.5/12 | 4, 3, 1, 1 |
| NMOS current sources: M15, M16, M24, M25 | 1.5/4 | 6, 6, 1, 1 |
| PMOS cascode: M7, M8, M33 | 7.6/2 | 4, 4, 1 |
| NMOS cascode: M13, M14, M35 | 2.1/2 | 4, 4, 1 |
| Output PMOS and its bias copy: M17, M19, M37 | 5/0.8 | 5, 5, 2 |
| Output NMOS and its bias copy: M18, M20, M40 | 1.8/0.8 | 5, 5, 2 |
| Class-AB PMOS and its bias copy: M9, M11, M38 | 8.05/2 | 2, 2, 3 |
| Class-AB NMOS and its bias copy: M10, M12, M41 | 2.85/2 | 2, 2, 3 |
| CMFB pair: M22, M23 | 2.3/4 | 1, 1 |
| Degeneration resistors, RK | 0.35/38 | One strip each, RK: 2 in parallel |
| RCP, RCN | 0.35/190 | 5 strips of 38 µm in series |
| RZ1, RZ2 | 0.35/83 | 2 strips of 41.5 µm in series |
| All MIM capacitors | 22.2 × 22.2 | 14 units, 8 of them for CK |

The two cascode choppers have different sizes: xCHU is 3/1 µm (PMOS/NMOS), and xCHL is 1/3 µm. The input chopper has the same size as xCHU.

## Position of the choppers

The input chopper is a separate cell in front of the core. The two cascode choppers must stay in the core, because they connect between the cascode transistors.

An output chopper is not necessary and does not operate correctly here. Two versions were simulated with a 25 kHz clock and an output signal of 1 V:

| Version | Change of the output voltage in each clock period |
| --- | --- |
| Input chopper and cascode switches | 0.1 mV |
| Input chopper and output chopper | 2.4 V |

With an output chopper, the outputs of the amplifier must change polarity at each clock edge. The amplifier is too slow for this.
In this test, the cascode switches were single transistors.

## Testbenches

The testbenches are the same as the [testbenches of `tia_core_ct`](../tia_core_ct/README.md#testbenches), with the input chopper in front of the core. Two tests are new.

![Testbench](img/testbench.png)

| Testbench | Measurement |
| --- | --- |
| `noise_chop` | Noise with the chopper clock. ngspice has no periodic noise analysis. The test measures the noise of each device near the odd harmonics of the clock, and [`scripts/chopped_noise.py`](../../scripts/chopped_noise.py) adds the parts: S = (8/π²) · Σ S(n · 25 kHz)/n² |
| `chop_tran` (`mc_chop`) | Offset and ripple with the clock and with mismatch |

The clock operates in `cmfb_tran`, `mc_chop`, and the LED and power-up plots. In all other tests it is stopped, and the choppers are straight connections.
The source `VCHOP` in each testbench makes the clock. The parameters `vchop`, `fchop` and `tdchop` set its level, frequency and start time.
`noise_chop` uses a fixed frequency of 25 kHz in its calculation.

The parameters `ltg`, `wptg` and `wntg` set the transmission gates of the input chopper. `linv`, `wpinv` and `wninv` set its inverter. The values are in µm, without a unit.
The two cascode choppers have their sizes in the schematic of the core.

## Verification

| Sizes | Test | Conditions |
| --- | --- | --- |
| Before the change to layout units | Gain, phase margin, bandwidth, power, noise, swing, distortion | 5 corners, 3 supplies, 3 temperatures, all R_F codes |
| Before the change to layout units | Mismatch | 200 runs. The chopper test has 190 valid runs |
| Final | Gain, phase margin, common-mode loop, power, noise, swing, distortion, input range, start-up, step response | 3 to 7 conditions for each test, with the worst corners of the earlier run |

The change to layout units keeps the currents and the areas almost the same.
The [CACE results](cace/README.md) contain the date of each run. The Bode plots and the transient plots can be from an earlier version.

## Limits of the results

- The noise with the clock is a calculation from noise results without a clock. It does not include charge injection or clock jitter.
- The noise of some switches in the cascode choppers is not in the sum, because ngspice gives no number for them. The noise of the switches with a result is less than 1 nV/√Hz. The total is 55 to 87 nV/√Hz.
- The solver of ngspice sometimes finds states that are not physical in transient tests, for example a negative supply current. The larger rheostat switch makes this more frequent. `power_up`, `cm_latch`, `cmfb_tran` and `chop_tran` have a maximum time step of 0.2 µs to prevent this, and `icmr` uses the trapezoidal method.
- The mismatch runs are at tt and 27 °C only.
- The area is the sum of W × L of the devices. It is not a layout area. It does not include the input chopper (10 µm²).
- The feedback code must be one of the four R_F and C_F pairs. Other codes have a phase margin as low as 21°. Refer to the [Bode plots](bode/README.md).

## Run the tests

```sh
scripts/characterize.py tia_core_ct_lp                # typical point, all codes
scripts/characterize.py tia_core_ct_lp --profile pvt  # 5 corners, 3 supplies, 3 temperatures
scripts/characterize.py tia_core_ct_lp --profile mc   # 200 mismatch runs
scripts/characterize.py tia_core_ct_lp --bode         # Bode plots of all 16 codes, ideal R and C
scripts/characterize.py tia_core_ct_lp --tran         # transient plots: light to voltage, power-up
```

Do not run two TIA cells at the same time. They use the same directory for the start values.
