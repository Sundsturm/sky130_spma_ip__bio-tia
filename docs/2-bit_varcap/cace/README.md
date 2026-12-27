# 2-bit_varcap: CACE results

`scripts/characterize.py` writes this file. Do not edit it.

- Limits met: **0 of 0**
- PDK: sky130B, ngspice, PDK combined models
- Layout and post-layout results: TBA

`info` shows that the proposal has no limit for the value.

## Typical values

Condition: corner tt, 27 °C, VDD = 3.3 V, schematic. Use these values to compare the cell with other designs.

`code`: 0..3 = 5p, 15p, 25p, 35p.

| Test | Value | Unit | code=0 | code=1 | code=2 | code=3 |
| --- | --- | --- | --- | --- | --- | --- |
| `capacitance` | Capacitance | pF | 5 | 15 | 25 | 35 |
| `capacitance` | Error from the nominal value | % | 5.171e-10 | -5.948e-06 | -2.638e-05 | -2.139e-05 |

## Results

Typ is the value at the typical condition. If the test uses more than one code, Typ is the range of the codes.
For a mismatch test (`mc`), Typ is the mean of the runs.

| Test | Value | Unit | Limit | Min | Typ | Max | Points | Profile | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `capacitance` | Capacitance | pF | – | 5 | 5 to 35 | 35 | 180 | pvt | info |
| `capacitance` | Error from the nominal value | % | – | -0.0001019 | -2.638e-05 to 5.171e-10 | 4.111e-09 | 180 | pvt | info |

## Results for each code

Each cell gives the minimum and the maximum over the conditions.

| Value | Unit | code=0 | code=1 | code=2 | code=3 |
| --- | --- | --- | --- | --- | --- |
| Capacitance | pF | 5 to 5 | 15 to 15 | 25 to 25 | 35 to 35 |
| Error from the nominal value | % | -2.53e-08 to 4.111e-09 | -2.214e-05 to -2.17e-06 | -0.0001019 to -9.15e-06 | -8.231e-05 to -7.465e-06 |

## Tests

- `capacitance`: Small-signal capacitance at 1 kHz. Run `RUN_2026-12-27_07-53-43`, schematic.

## Plots

![Capacitance](img/capacitance_C_VAL_vs_code.png)
