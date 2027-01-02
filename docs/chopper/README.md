# Differential chopper

`chopper` is a differential switch. It connects two inputs to two outputs, directly or crossed.
It has four transmission gates (`tg`) and one inverter (`inv`). [`tia_core_ct_lp`](../tia_core_ct_lp/README.md) contains two choppers in its cascode (codes 4 and 5). The input chopper (code 3) stands in front of that core.

**Result: one clock pin is sufficient.** The internal inverter makes the second clock phase. The two switch pairs conduct at the same time for less than 0.5 ns. The error that this causes is very small.

| Item | Status |
| --- | --- |
| Schematic | Complete |
| Simulation of the schematic | [CACE results](cace/README.md) |
| Layout, DRC and LVS | TBA |
| Simulation with parasitics | TBA |

![Schematic of chopper](img/schematic.png)

## Pins

| Pin | Direction | Function |
| --- | --- | --- |
| CHOP | Input | Clock, 0 V to AVDD. 0: IN1 to OUT1, IN2 to OUT2. 1: crossed |
| IN1, IN2 | Input | Differential input |
| OUT1, OUT2 | Output | Differential output |
| AVDD, AVSS | Supply | 3.0 V to 3.6 V, and ground |

## Sizes

The sizes depend on the position in the amplifier. The `code` of the tests selects the size. All channel lengths are 0.5 µm.

| Code | Position | Level | NMOS / PMOS width | Source of the size |
| --- | --- | --- | --- | --- |
| 0 | Input | VDD/2 | 2 / 4 µm | Sizing note |
| 1 | Upper, PMOS side | Near VDD − 0.6 V | 2 / 10 µm | Sizing note |
| 2 | Lower, NMOS side | Near 0.6 V | 10 / 2 µm | Sizing note |
| 3 | Input | VDD/2 | 1 / 3 µm | Small set, used with `tia_core_ct_lp` |
| 4 | Upper, PMOS side | Near VDD − 0.6 V | 1 / 3 µm | Small set, used in `tia_core_ct_lp` |
| 5 | Lower, NMOS side | Near 0.6 V | 3 / 1 µm | Small set, used in `tia_core_ct_lp` |

## Results

The values are the minimum and maximum for 5 corners, 3 supplies and 3 temperatures. The clock is 25 kHz.

| Value | Code 0 | Code 1 | Code 2 | Code 3 | Code 4 | Code 5 |
| --- | --- | --- | --- | --- | --- | --- |
| On-resistance, kΩ | 1.5 to 4.4 | 0.66 to 1.3 | 0.19 to 0.39 | 2.6 to 8.9 | 2.4 to 4.6 | 0.66 to 1.4 |
| Leakage current, maximum, pA | 1.1 | 10.5 | 9.6 | 0.6 | 10.2 | 9.6 |
| Time when the two pairs conduct, ps | 162 to 259 | 273 to 407 | 306 to 469 | 134 to 216 | 156 to 252 | 157 to 268 |
| Power from AVDD, maximum, nW | 9.0 | 13.7 | 15.2 | 7.9 | 8.5 | 9.0 |
| Voltage step at the output, maximum, mV | 5.1 | 20.8 | 17.3 | 3.8 | 7.2 | 6.4 |

With mismatch, the residual input current is between −3.5 pA and 2.3 pA, σ = 0.78 pA (400 runs: codes 0 and 3, 200 each, at tt).
The limit is ±50 pA. This is the current that causes an error of 100 µV with R_F = 1 MΩ.

## Use the cell

Three choppers of the small set use less than 0.03 µW together.

- **Set all six size parameters on each symbol.** The default values of the symbol (`wptg=3u` and others) have the unit µ. The PDK models already use µm, thus these values do not simulate. Write `wptg=3`, not `wptg=3u`.
- **Do not simulate `chopper.sch` as the top cell with parameters.** xschem removes the parameters from the `.subckt` line of a top cell. The testbenches set the sizes with global `.param` lines. As a part of a larger schematic, the cell operates correctly.

## Run the tests

```sh
scripts/characterize.py chopper                # typical point, all sizes
scripts/characterize.py chopper --profile pvt  # 5 corners, 3 supplies, 3 temperatures
scripts/characterize.py chopper --profile mc   # 200 mismatch runs
```

| Testbench | Measurement |
| --- | --- |
| `ron` | On-resistance and leakage current |
| `clock` | Overlap time, power, residual current and voltage step with a 25 kHz clock |
