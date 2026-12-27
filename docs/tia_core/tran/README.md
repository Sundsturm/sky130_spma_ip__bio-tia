# tia_core: transient plots

`scripts/characterize.py --tran` writes this file. Do not edit it.

Condition: tt, 3.3 V, 27 °C. ngspice made the plots.

## Light to voltage: PPG heartbeat

A BPW34 photodiode receives 20 µW of constant light and a pulse of 1 µW at 72 beats per minute.
The pulse shape is synthetic. The real feedback banks are set to RF_SEL = 11 (1 MΩ) and CF_SEL = 00 (5 pF).
An ideal current source cancels the constant light, because the IDAC is TBA. The CMFB is ideal.

The second plot shows the current in µA and the voltage in V on the same axis. The voltage is OUTN − OUTP, because OUTP decreases when the light increases.
The expected gain is 2 × R_F.

Photodiode model: 72 pF and 2 nA dark current are typical values from the OSRAM BPW 34 B datasheet.
The sensitivity of 0.62 A/W and the shunt resistance of 1 GΩ are assumptions.
The simulation does not include noise. Thus the output of the real circuit has more noise than the plot.

Testbench: [`testbenches/xschem/tb_tia_core_ppg.sch`](../../../testbenches/xschem/tb_tia_core_ppg.sch)

| Value | Result | Unit |
| --- | --- | --- |
| Photocurrent after DC cancel (peak-to-peak) | 0.6206 | µA |
| Output voltage (peak-to-peak) | 1.246 | V |
| Gain | 2.007 | MΩ |
| Output common-mode error | -7.375 | mV |
| Minimum of OUTP and OUTN | 1.331 | V |
| Maximum of OUTP and OUTN | 1.954 | V |

![Light power](img/ppg_1_light.svg)

![Current and voltage](img/ppg_2_current_voltage.svg)

![Outputs](img/ppg_3_outputs.svg)

## Light to voltage: LED pulses with the clocked CMFB

The photodiode receives 5 µW of constant light and LED pulses of 8 µW. Each pulse is 100 µs long.
The feedback banks are set to RF_SEL = 01 (100 kΩ) and CF_SEL = 10 (25 pF).
The SC-CMFB operates with non-overlapping clocks at 25 kHz. The pulses start after the power-up is complete.
The photodiode model and the ideal cancel current are the same as in the PPG test.

Testbench: [`testbenches/xschem/tb_tia_core_led.sch`](../../../testbenches/xschem/tb_tia_core_led.sch)

| Value | Result | Unit |
| --- | --- | --- |
| Photocurrent step | 4.96 | µA |
| Output voltage step | 1.035 | V |
| Gain | 0.2087 | MΩ |
| Rise time from 10 % to 90 % | 4.748 | µs |
| Output common-mode error | -10.45 | mV |
| Minimum of OUTP and OUTN after the power-up | 1.122 | V |
| Maximum of OUTP and OUTN after the power-up | 2.161 | V |

![Light power](img/led_1_light.svg)

![Current and voltage](img/led_2_current_voltage.svg)

![Outputs](img/led_3_outputs.svg)

## Power-up and step

The supply increases to 3.3 V in 100 µs. The SC-CMFB operates with non-overlapping clocks at 25 kHz.
At 2 ms, an input current of 0.5 µA gives a step of 1 V. R_F and C_F are ideal parts of 1 MΩ and 5 pF.

Testbench: [`testbenches/xschem/tb_tia_core_tran.sch`](../../../testbenches/xschem/tb_tia_core_tran.sch)

| Value | Result | Unit |
| --- | --- | --- |
| Time until the output common mode is within 20 mV of its final value | 0.9605 | ms |
| Output common-mode error | -8.63 | mV |
| Output step | 1 | V |
| Rise time from 10 % to 90 % | 8.066 | µs |

![Power-up](img/tran_1_power_up.svg)

![Step](img/tran_2_step.svg)
