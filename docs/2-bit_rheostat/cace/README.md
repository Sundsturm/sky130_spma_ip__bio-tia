# 2-bit_rheostat: CACE results

`scripts/characterize.py` writes this file. Do not edit it.

- Limits met: **0 of 0**
- PDK: sky130B, ngspice, PDK combined models
- Layout and post-layout results: TBA

`info` shows that the proposal has no limit for the value.

## Results

| Test | Value | Unit | Limit | Min | Max | Points | Profile | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `resistance` | Resistance | kΩ | – | 27.67 | 1004 | 180 | pvt | info |
| `resistance` | Error from the nominal value | % | – | 0.1452 | 20.82 | 180 | pvt | info |
| `resistance` | Change over the output swing | % | – | 0.2147 | 28.51 | 180 | pvt | info |

## Results for each code

Each cell gives the minimum and the maximum over the conditions.

| Value | Unit | code=0 | code=1 | code=2 | code=3 |
| --- | --- | --- | --- | --- | --- |
| Resistance | kΩ | 27.67 to 30.2 | 102.5 to 104.8 | 352.2 to 354.5 | 1001 to 1004 |
| Error from the nominal value | % | 10.67 to 20.82 | 2.514 to 4.847 | 0.6329 to 1.291 | 0.1452 to 0.3796 |
| Change over the output swing | % | 6.956 to 28.51 | 2.066 to 9.043 | 0.6107 to 2.787 | 0.2147 to 1.015 |

## Tests

- `resistance`: OUT swept by +-0.775 V around VDD/2. Run `RUN_2026-12-27_07-48-08`, schematic.

## Plots

![Resistance](img/resistance_R_ERR_vs_code.png)

![Resistance](img/resistance_R_NL_vs_code.png)
