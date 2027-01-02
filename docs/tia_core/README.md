# TIA core

`tia_core` is the amplifier of the Bio-TIA. The amplifier is a fully differential class-AB operational transconductance amplifier (OTA).
The amplifier operates as a transimpedance amplifier (TIA) with two on-chip feedback banks.

| Item | Status |
| --- | --- |
| Schematic | Complete |
| Simulation of the schematic | [CACE results](cace/README.md), [Bode plots](bode/README.md), [transient plots](tran/README.md) |
| Layout, DRC and LVS | TBA |
| Simulation with parasitics | TBA |
| Chopper, IDAC, clock generator, top level | TBA |

**NOTE:** The results are from before the switch of the 25 kΩ tap in `2-bit_rheostat` changed from 1 unit to 4 units. Refer to [Rheostat switch](../tia_core_ct_lp/README.md#rheostat-switch).

![Schematic of tia_core](img/schematic.png)

## Files

| File | Contents |
| --- | --- |
| [`schematics/tia_core.sch`](../../schematics/tia_core.sch) | Schematic |
| [`TIA_core_v5.drawio`](TIA_core_v5.drawio) | Architecture drawing |
| [Sizing derivation](<Bio-TIA Class-AB OTA Sizing/Bio-TIA Class-AB OTA — sizing derivation.md>) | Calculation of each device size |
| [`cace/tia_core.yaml`](../../cace/tia_core.yaml) | Test conditions and limits |
| [`cace/templates/tia_core/`](../../cace/templates/tia_core) | Testbenches |
| [`cace/README.md`](cace/README.md) | Results |
| `report.html` | This page and the results in one file |

## Pins

| Pin | Direction | Function |
| --- | --- | --- |
| VDD, VSS | Supply | 3.0 V to 3.6 V, and ground |
| VB4 | Input | Bias input. An external source supplies 1 µA into this pin |
| INN, INP | Input | Amplifier inputs |
| OUTP, OUTN | Output | Amplifier outputs |
| VCM | Input | Common-mode reference, VDD/2 |
| PHI1, PHI1_N | Input | Clock phase 1 and its complement |
| PHI2, PHI2_N | Input | Clock phase 2 and its complement |

**CAUTION: Do not set PHI1 and PHI2 to high at the same time.** If the two phases overlap, the switches connect OUTP and OUTN to VCM.
The switches also connect the common-mode control node to VB4. The common-mode loop then does not operate.

## Feedback codes

Use only the four pairs in this table. The other codes are available, but some of them have a small phase margin.

| RF_SEL | R_F | CF_SEL | C_F |
| --- | --- | --- | --- |
| 00 | 25 kΩ | 11 | 35 pF |
| 01 | 100 kΩ | 10 | 25 pF |
| 10 | 350 kΩ | 01 | 15 pF |
| 11 | 1 MΩ | 00 | 5 pF |

R_F is the resistance on each side. The differential gain is 2 × R_F.

## Testbenches

All testbenches use the same drawing. The feedback banks are the real [rheostat](../2-bit_rheostat/cace/README.md) and [capacitor](../2-bit_varcap/cace/README.md) schematics.

![Testbench with clocks](img/testbench.png)

| Testbench | Measurement |
| --- | --- |
| `ac` | Open-loop gain, phase margin. All 16 codes at the typical corner |
| `transimp` | Transimpedance, bandwidth, noise bandwidth |
| `noise` | Input current noise from 0.5 Hz to 20 Hz, SNR, dynamic range |
| `dc_op` | Supply current, power, raw offset |
| `swing`, `thd` | Output swing at 1 dB compression, distortion at 20 Hz |
| `cmfb_tran` | Power-up with the real clocks at 25 kHz |
| `tran_small`, `tran_large` | Step response, slew rate |
| `icmr`, `gain_tc` | Common-mode range, temperature coefficient |
| `cmrr`, `psrr` | Rejection with mismatch |
| `power_up` | DC start values for the other testbenches |

The clocked common-mode feedback (CMFB) has no static operating point. Thus `cmfb_tran` uses the clocks, and the other testbenches use an ideal CMFB.
The ideal CMFB has an output range of 0 V to VDD.

The DC solver can find a state that the circuit does not reach. Before each run, the script simulates a power-up and gives the node voltages to the solver.
If the supply current or the output common mode is incorrect, the testbench gives an error and no value.

## Run the tests

One script runs all cells. [`cells.yaml`](../../cells.yaml) contains the list of cells.

```sh
scripts/characterize.py tia_core                   # typical point, all codes
scripts/characterize.py tia_core --profile pvt     # 5 corners, 3 supplies, 3 temperatures
scripts/characterize.py tia_core --profile mc      # 200 mismatch runs
scripts/characterize.py tia_core --param noise thd # only these tests
scripts/characterize.py tia_core --gui             # CACE web page, http://localhost:5000
scripts/characterize.py tia_core --bode            # Bode plots of all 16 codes, ideal R and C
scripts/characterize.py tia_core --tran            # transient plots: light to voltage, power-up
scripts/characterize.py all                        # all cells
```

In the CACE web page, select the parameters, and then start the simulation. The page shows only the results of its own runs.

To open a testbench, do these steps:

1. Go to the directory `cace/templates`.
2. Run `xschem tia_core/ac.sch`.

If the bank symbols are missing, run `scripts/characterize.py tia_core` one time. The script makes the symbols.

## Examine the plots in xschem

Four testbenches in `testbenches/xschem` have launchers and graphs. These testbenches do not use CACE.

| Testbench | Graphs |
| --- | --- |
| `tb_tia_core_bode.sch` | Loop gain, loop phase and transimpedance of all 16 codes with ideal R and C |
| `tb_tia_core_ppg.sch` | Light, current and voltage of a PPG heartbeat |
| `tb_tia_core_led.sch` | Light, current and voltage of LED pulses, with the clocked CMFB |
| `tb_tia_core_tran.sch` | Power-up with the clocked CMFB, a 1 V step, and the clock phases |

1. Go to the root directory of the project.
2. Run `xschem testbenches/xschem/tb_tia_core_bode.sch`.
3. Hold Ctrl and click the launcher **1. Netlist and simulate**.
4. Wait until the ngspice window shows `FINISHED`.
5. Hold Ctrl and click launcher **2**.

![Bode testbench in xschem](img/bode_xschem.png)

## Differences from the proposal

- The proposal gives 1.55 V to 1.75 V for VCM. The tests use VDD/2, thus 1.5 V to 1.8 V.
- The proposal gives a continuous-time CMFB. The schematic has a switched-capacitor CMFB. For a comparison of the two, refer to [`tia_core_ct`](../tia_core_ct/README.md#comparison-with-the-sc-cmfb).
- The proposal gives 2 MΩ as the maximum R_F. The maximum of the bank is 1 MΩ on each side.

## Limits of the results

- The offset and the noise are values without the chopper. The values with the chopper are TBA.
- The noise result does not include the shot noise of the photodiode.
- The SNR and the dynamic range use a full scale of 2.8 V (peak-to-peak, differential).
