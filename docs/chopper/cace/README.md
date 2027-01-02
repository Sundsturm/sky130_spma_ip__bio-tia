# chopper: CACE results

`scripts/characterize.py` writes this file. Do not edit it.

- Limits met: **2 of 2**
- PDK: sky130B, ngspice, PDK combined models
- Layout and post-layout results: TBA

`info` shows that the proposal has no limit for the value.

## Typical values

Condition: corner tt, 27 °C, VDD = 3.3 V, schematic. Use these values to compare the cell with other designs.

`code`: Position and size: 0..2 = input 2/4, upper 2/10, lower 10/2; 3..5 = input 1/3, upper 1/3, lower 3/1 (NMOS/PMOS width in um, L = 0.5 um).

| Test | Value | Unit | code=0 | code=1 | code=2 | code=3 | code=4 | code=5 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `ron` | On-resistance | kΩ | 2.513 | 0.9486 | 0.2728 | 4.507 | 3.325 | 0.9384 |
| `ron` | Input leakage current | pA | 0.000857 | 8.401 | 8.396 | 0.0004424 | 8.4 | 8.399 |
| `clock` | Time when both switch pairs conduct | ps | 189.1 | 339.7 | 371.1 | 158.6 | 196.4 | 192 |
| `clock` | Clock power from AVDD | nW | 5.414 | 9.277 | 10.79 | 4.535 | 4.951 | 5.387 |
| `clock` | Residual input current, differential | pA | -7.5e-07 | 0 | 0 | -1.5e-07 | 0 | 0 |
| `clock` | Largest voltage step at the output | mV | 4.359 | 17.56 | 15.98 | 2.698 | 5.943 | 6.044 |

## Results

Typ is the value at the typical condition. If the test uses more than one code, Typ is the range of the codes.
For a mismatch test (`mc`), Typ is the mean of the runs.

| Test | Value | Unit | Limit | Min | Typ | Max | Points | Profile | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `ron` | On-resistance | kΩ | – | 0.1936 | 0.2728 to 4.507 | 8.857 | 270 | pvt | info |
| `ron` | Input leakage current | pA | – | 3.469e-06 | 0.0004424 to 8.401 | 10.51 | 270 | pvt | info |
| `clock` | Time when both switch pairs conduct | ps | – | 133.8 | 158.6 to 371.1 | 468.5 | 270 | pvt | info |
| `clock` | Clock power from AVDD | nW | – | 2.691 | 4.535 to 10.79 | 15.21 | 270 | pvt | info |
| `clock` | Residual input current, differential | pA | ≥ -50 to ≤ 50 | -1e-05 | -7.5e-07 to 0 | 1e-05 | 270 | pvt | pass |
| `clock` | Largest voltage step at the output | mV | – | 2.346 | 2.698 to 17.56 | 20.84 | 270 | pvt | info |
| `mc_ires` | Residual input current, differential | pA | ≥ -50 to ≤ 50 | -3.51 | 0.002324 | 2.317 | 400 | mc | pass |

## Worst case of each limit

| Value | Worst | Unit | Condition |
| --- | --- | --- | --- |
| Residual input current, differential (minimum) | -1e-05 | pA | code 1, corner ss, temperature -40, vdd 3.3 |
| Residual input current, differential (maximum) | 1e-05 | pA | code 1, corner fs, temperature 85, vdd 3.0 |
| Residual input current, differential (minimum) | -3.51 | pA | code 0, corner tt_mm |
| Residual input current, differential (maximum) | 2.317 | pA | code 0, corner tt_mm |

## Results for each code

Each cell gives the minimum and the maximum over the conditions.

| Value | Unit | code=0 | code=1 | code=2 | code=3 | code=4 | code=5 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| On-resistance | kΩ | 1.466 to 4.424 | 0.6626 to 1.329 | 0.1936 to 0.3919 | 2.63 to 8.857 | 2.366 to 4.604 | 0.6569 to 1.363 |
| Input leakage current | pA | 3.469e-06 to 1.057 | 7.2 to 10.51 | 1.875 to 9.6 | 5.204e-06 to 0.5544 | 7.2 to 10.15 | 5.542 to 9.6 |
| Time when both switch pairs conduct | ps | 161.9 to 258.5 | 273.2 to 406.5 | 306.3 to 468.5 | 133.8 to 215.6 | 155.9 to 251.5 | 157.3 to 267.9 |
| Clock power from AVDD | nW | 3.451 to 8.976 | 6.498 to 13.74 | 7.93 to 15.21 | 2.691 to 7.946 | 2.996 to 8.508 | 3.412 to 8.957 |
| Residual input current, differential | pA | -2.2e-06 to 3.25e-06 | -1e-05 to 1e-05 | -5e-06 to 5e-06 | -1e-06 to 1e-06 | -5e-06 to 5e-06 | -5e-06 to 5e-06 |
| Largest voltage step at the output | mV | 3.803 to 5.123 | 13.87 to 20.84 | 12.83 to 17.3 | 2.346 to 3.792 | 4.552 to 7.194 | 5.514 to 6.353 |

## Mismatch

| Value | Unit | Runs | Mean | Sigma | Min | Max |
| --- | --- | --- | --- | --- | --- | --- |
| Residual input current, differential | pA | 400 | 0.002324 | 0.776 | -3.51 | 2.317 |

## Tests

- `ron`: DC, 1 uA through each switch, maximum of the four switches. Run `RUN_2027-01-02_04-22-43`, schematic.
- `clock`: 1 ns clock edges, stiff inputs, 0.6 pF at each output. Run `RUN_2027-01-02_04-22-43`, schematic.
- `mc_ires`: 50 pA gives 100 uV at the output with R_F = 1 MOhm. Run `RUN_2027-01-02_04-29-06`, schematic.
