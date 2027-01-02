# TIA core with continuous-time CMFB, low power

`tia_core_ct_lp` is [`tia_core_ct`](../tia_core_ct/README.md) with smaller currents. The circuit is the same, but the cascode has two [choppers](../chopper/README.md). A third chopper, the input chopper, stands in front of the core.

**Result: the typical power is 97.6 µW (`tia_core_ct`: 489 µW). This is less than the target of 100 µW.**
The cell meets 18 of 21 limits. The three limits that it does not meet are the same three that `tia_core_ct` does not meet: noise without the clock, output swing and distortion.
With the chopper clock, the noise meets its limit in all cases.

The target applies to the typical condition (tt, 27 °C, 3.3 V). The power is 117 µW at the worst corner (ff, 85 °C, 3.6 V).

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
| VB4 | Input | Bias input. An external source supplies 1 µA. The cell divides this current by five |
| INN, INP | Input | Amplifier inputs. Connect them to the outputs of the input chopper |
| OUTP, OUTN | Output | Amplifier outputs |
| VCM | Input | Common-mode reference, VDD/2 |
| CHOP | Input | Chopper clock, 25 kHz, 0 V to VDD. The input chopper must use the same clock |

**The cell must have the clock.** Without it, the noise with R_F = 25 kΩ is 86 pA at the typical condition. The limit is 30 pA.

## Comparison with `tia_core_ct`

The values are for 5 corners, 3 supplies and 3 temperatures, or for 200 mismatch runs at tt.

| Value | Limit | `tia_core_ct` | `tia_core_ct_lp` |
| --- | --- | --- | --- |
| Power, typical | – | 489 µW | **97.6 µW** |
| Power, all corners | – | 408 µW to 568 µW | 79 µW to 117 µW |
| Phase margin of the signal loop, minimum | ≥ 50° | 55.1° | 52.9° |
| Phase margin of the common-mode loop, minimum | ≥ 45° | 65.1° | 66.6° |
| Open-loop DC gain, minimum | ≥ 75 dB | 102.6 dB | 97.5 dB |
| Bandwidth, minimum | ≥ 2.27 kHz | 31.9 kHz | 33.3 kHz |
| Input noise with the clock, maximum | ≤ 30 pA | Typical only: 3.3 pA | 8.5 pA |
| Input noise without the clock, maximum | ≤ 30 pA | 62.9 pA, **45 of 180 fail** | 100 pA, **45 of 180 fail** |
| Output swing, minimum | ≥ 2.4 V | 1.072 V, **10 of 180 fail** | 1.070 V, **10 of 180 fail** |
| Distortion, maximum | ≤ 2 % | 2.702 %, **4 of 180 fail** | 2.701 %, **4 of 180 fail** |
| Input common-mode margin, minimum | ≥ 0 mV | 380 mV | 676 mV |
| Output common-mode error, mismatch | ±50 mV | −22.8 mV to 23.9 mV | −19.7 mV to 16.4 mV |
| Offset without the clock, σ | – | 1.36 mV | 1.57 mV |
| Offset with the clock, maximum | – | Not measured | 0.49 mV, σ = 0.15 mV |
| Supply current, mismatch | – | Not in CACE | 25.0 µA to 35.9 µA, σ = 2.2 µA |
| Slew rate, minimum | – | 0.32 V/µs | 0.29 V/µs |
| Start-up time, maximum | – | 103 µs | 109 µs |
| Device area, estimate | – | 15 170 µm² | 9 000 µm² (−41 %) |

The swing and the distortion fail only with low R_F. The feedback resistor is then the load of the output. The smaller currents do not change these results.

## What the lower power costs

- **Noise.** The noise with the clock is approximately two times higher at the typical condition: 7.1 pA and not 3.3 pA. It stays less than one third of the limit.
- **Phase margin.** The minimum decreases by 2°. The remaining margin above the limit is 2.9°.
- **Clock.** The cell does not operate correctly without the chopper clock.
- **Ripple.** The offset of the amplifier becomes a ripple at 25 kHz. With R_F = 1 MΩ it is up to 221 mV peak-to-peak (200 mismatch runs). The next stage must filter it, or sample at the same point of each clock period. `tia_core_ct` with choppers has almost the same ripple for the same offset.

## Power and phase margin

![Phase margin for different output currents](img/tradeoff.png)

Only the output current changes between the points. The phase margin is at ss, 85 °C and 3.0 V.

| Power, typical | 25 kΩ | 1 MΩ | Common-mode loop | Result |
| --- | --- | --- | --- | --- |
| 69 µW | 45.4° | 52.3° | 56.5° | Does not meet 50° |
| 82 µW | 49.8° | 53.0° | 62.3° | Does not meet 50° |
| **97 µW** | 53.2° | 53.5° | 66.8° | **Selected** |
| 135 µW | 58.0° | 54.2° | 73.1° | Meets all limits |
| 169 µW | 60.6° | 54.5° | 76.4° | Meets all limits |

The noise is the same at all points (7.0 pA), because the output stage does not add noise at the input. These points come from a simulation model without choppers.

## Changes from `tia_core_ct`

| Part | `tia_core_ct` | `tia_core_ct_lp` | Reason |
| --- | --- | --- | --- |
| M26, R9 | 1 unit | 5 units | Divides the 1 µA at VB4. The unit current is 0.2 µA |
| M27, M28 | 6 units | 4 units | Less current |
| M5, M6, M15, M16, R3 to R6 | 9 units | 6 units | Less current |
| M7, M8, M13, M14 | 6 units | 4 units | Less current |
| Bias mirrors | L = 4 µm | L = 12 µm | The supply current changes less with mismatch. M15, M16, M24 and M25 keep 4 µm |
| M17, M19 | 5.4/0.8, 8 units | 17.28/0.8, 8 units | More transconductance for the same current |
| M18, M20 | 1.95/0.8, 8 units | 6.24/0.8, 8 units | The same reason |
| M9 to M12, M37 to M42 | – | New sizes | Set the output current |
| CZ1 to CZ4 | 4 pF each | 1 pF each | Phase margin with R_F = 1 MΩ |
| RZ1, RZ2 | 1.41/7.84 | 1.41/300, 69 kΩ | Phase margin with R_F = 25 kΩ |
| CK | 8 pF | 4 pF | With 8 pF and 0.2 µA, the common mode oscillated at start-up and did not settle |
| RK | 0.35/30 | 0.35/60 | Phase margin of the common-mode loop |
| xCHU, xCHL | – | Choppers in the cascode | Move the offset and the 1/f noise to 25 kHz |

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

## Limits of the results

- The noise with the clock is a calculation from noise results without a clock. It does not include charge injection or clock jitter.
- The noise of some switches in the cascode choppers is not in the sum, because ngspice gives no number for them. The noise of the switches with a result is less than 1 nV/√Hz. The total is 50 to 79 nV/√Hz.
- For the corner results, except noise and input range, and for the mismatch results, the input chopper was inside the core. The connections and the sizes were the same.
- One of the 200 samples of `mc_chop` had a solution that is not physical (a supply current of −2.9 mA). It was replaced by a repeat with a different solver. Four different solver settings give the same normal result. A new run with the current testbench uses this solver for all samples.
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
