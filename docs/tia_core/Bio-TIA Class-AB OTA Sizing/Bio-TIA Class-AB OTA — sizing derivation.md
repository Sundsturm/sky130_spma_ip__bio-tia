# Bio-TIA Class-AB OTA — sizing derivation

Dec 20, 2026 · @James

Read this tab first before each derivation step. It records the assumptions, the frozen decisions, the open questions and the status of each section.

## Assumptions register

| Tag | Item | Value | Reason | Status |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |
| \[A\] | Tail split | I\_T,P = I\_T,N = I\_T | In weak inversion, gm per µA is nearly equal for both types; simplest bias | Frozen |
| \[A\] | Cascode branch current | I\_C = I\_T, so I\_K = 1.5·I\_T and I\_S + I\_J = 1.5·I\_T \[D\] | Cascodes keep I\_T/2 at full slew; moderate M5/M6 noise weight | Frozen |
| \[A\] | CMFB injection share | I\_J/(I\_S + I\_J) = 56 %, so I\_J = 5 µA and I\_S = 4 µA \[D\] | Prevents a common-mode latch at 0 V or at VDD (Budget section). The first value was 22 % | Frozen (accepted 2026-12-24) |
| \[D\] | Output quiescent current | I\_Q = 48 µA per output device (gm\_out = 0.96 mS at gm/Id = 10) | Budget section: with 25 pF at each pad, 60° needs gm\_out ≥ 0.83 mS | Frozen (P7) |
| \[A\] | SC-CMFB switches | Transmission gates for S1–S6 | The switched voltages (outputs, V\_CM, VB4) are near mid-rail | Frozen |
| \[A\] | Split-Miller caps | CZ1 = CZ2 and CZ3 = CZ4 | Cancels the Monticelli pole–zero doublet (Small-signal check) | Frozen |
| \[A\] | Input-node resistance | R\_in = R\_sh/2 ‖ r\_IDAC ≥ 100 MΩ (500 MΩ used in the check) | Makes β(0) ≈ 1 and keeps R\_F from loading the output at DC; confirm R\_sh of the photodiode and the IDAC output resistance | Open |
| \[A\] | GBW nominal | GBW = 1.91 MHz, because I\_T = 6 µA is in whole 1 µA units \[D\] | Above the 60° β-only floor (1.53 MHz). The core current is 2 µA more than its minimum at 2.25 MHz | Frozen (P7) |
| \[A\] | Miller capacitance | C\_C = 8 pF per side, so CZ1 = CZ2 = 4 pF | gm\_in = 96 µS gives 3 dB less noise power than C\_C = 4 pF, for 5 µA. About 4000 µm² MIM per side. With the pad load, 8 pF is not the minimum-current value | Frozen (P7) |
| \[A\] | Zero placement | m = R\_Z·gm\_out = 2, so R\_Z = 2.08 kΩ \[D\] | LHP zero at 19 MHz; simulated PM is 61.2°. m has only a small effect on the PM | Frozen (P7) |
| \[A\] | Output load | C\_ext = 5 pF; C\_SC = 2 pF per output | Next-stage load is not given; SC-CMFB sense cap size | Open |
| \[A\] | Output-stage parasitics | C1 = 0.19 pF \[D\]; f\_pX = 21 MHz | C1 is from the HV LUT. The LUT capacitances give f\_pX = 41 MHz. The hand budget uses 21 MHz, because layout parasitics are not known | C1 done; f\_pX waits for the layout |
| \[A\] | Inversion levels | (gm/Id)\_in = 16; (gm/Id)\_out = 10. I\_T = 6 µA for gm\_in = 96 µS | PDK models: the NMOS maximum is approximately 18.5 S/A, so 20 is not possible. M3 and M4 use 15.5. Other roles: Noise section 6 | Frozen (P7) |
| \[A\] | PM margins | gm\_out = 1.15 × minimum; PVT = ±20 % on GBW, gm\_out, R\_Z | Covers parasitic assumptions; worst PVT PM is 57.1° in the model and 58.3° in ngspice corners. The first factor was 1.25 | Frozen |
| \[A\] | Monticelli replica ratios | I\_B = 6 µA; M17 : M37 = M18 : M40 = 8 : 1; M9 : M38 = M10 : M41 = 1 : 2 | Equal current density in each replica pair gives I\_Q = 8·I\_B = 48 µA | Frozen (P7) |
| \[A\] | EKV slope factor and floating pair | n = 1.35; (gm/Id)\_float = 15 | Not used in v5. The I\_P/I\_N curve and I\_min now come from ngspice | Retired |
| \[A\] | External load | 25 pF per output, in addition to C\_ext = 5 pF | Estimate for pad, package, board and 10× probe; not in the proposal | Open |

## Frozen decisions

| Decision | Value | Reason | Section |
| --- | --- | --- | --- |
| Method base | PGA gm/Id steps ①–⑮; square-law steps are not used | Square-law sizing is not accurate; the LUT method gave usable results in the PGA | Method |
| Stop point | Each device goes to W and L from the HV LUT (James, 2026-12-24) | The SKY130 HV LUT exists. The first rule stopped each device at its lookup query | All |
| Tags | \[K\] known, \[A\] assumed, \[D\] derived, \[L\] lookup-pending | Shows the source of each value | All |
| ICMR as a driver | Not used; check only that both input pairs stay ON at V\_CM = VDD/2 over PVT | The TIA holds the input CM at V\_CM | Method |
| CMRR step | Replaced by the CMFB loop design | Table 5 has no CMRR; the CMFB loop sets the output CM | Method |
| Netlist base | TIA\_core\_v5.drawio (P7 changes accepted by James, 2026-12-24) | Corrected Fig. 2 plus the redesign below. The simulated netlist and the drawing have the same connections and sizes | All |
| Input gates | M1, M3 = INN; M2, M4 = INP; drains as drawn (M4→X1, M2→Y1, M3→X2, M1→Y2) | Matches Zhou et al. Fig. (b); the only working FD routing | Ontology |
| CMFB | SC-CMFB sense (C1a/b, C2a/b, S1–S6 on φ1/φ2) drives M43; the M44 diode drives PMOS M21/M22 into X1/X2; M15/M16 on fixed VB4; old CT-CMFB (M21–M25, RCP/RCN) removed | No resistive load on the outputs; the CM loop stays at two stages v5 keeps the v4 correction of the positive feedback in v3 (Class-AB section 7). Simulate v5 only. | Ontology, Class-AB |
| Degeneration | Unit resistor 280 kΩ for each 1 µA. R1, R2, R16, R17 are removed; R3/R4 (M5/M6), R5/R6 (M15/M16), R7/R8 (M21/M22), R18 (M43), R19 (M44) | Lower current-source noise and better mirror matching, as in Zhou et al. | Noise, Budget |
| Tail names | M27 PMOS-pair tail, M28 NMOS-pair tail, M26 bias reference | Fig. 2 already uses M6–M8 | Ontology |
| Bias network | Replica stacks fed by IBIAS\_OTA: VB4 ref (M26, R9); VB1 (M29, M30); VB2 wide-swing (M31–M33); VB3 wide-swing (M34–M36); VB5 Monticelli replica (M37–M39); VB6 Monticelli replica (M40–M42). P7 adds VB4T (M45, R20, M46) and VB1T (M47, M48) for M27, M28, M39 and M42. R16 and R17 are removed | Each leg copies the branch it biases, so currents and Iq track over PVT; an external reference needs no start-up circuit | Ontology, Class-AB |
| Bias names | VB1 PMOS sources; VB2 PMOS cascodes; VB3 NMOS cascodes; VB4 NMOS sinks and SC-CMFB reference; VB5/VB6 Monticelli; VB7 retired | One name per bias role | All |
| Current split | I\_T,P = I\_T,N = I\_C = 6 µA; I\_K = 9 µA; I\_S = 4 µA; I\_J = 5 µA | Whole 1 µA units. Meets the no-cut-off conditions and the two latch conditions in the Budget section | Ontology, Budget |
| Supply current \[D\] | I\_VDD = 140 µA; simulated 149 µA, 160 µA maximum over corners. Limit: 417 µA (1.5 mW at 3.6 V) | M27 (6) + M5, M6 (8) + M21, M22 (10) + M44 (2) + M17, M19 (96) + bias (18), in µA | Budget |
| SC-CMFB clock | Reuse the chopper NOV-CLK phases φ1/φ2 | James’s answer; no extra clock domain | Class-AB, Noise |
| IBIAS\_OTA | Sourced into the pin by the SoC; 1 µA, configurable \[K\] | James’s answer; matches the M26 diode reference in v3 | Bias network |

## Open questions

| Question | Needed for | Answer |
| --- | --- | --- |
| Notes p. 2, Op-Amp Ontology, red notes: what is the rule with “≤ Cc/(CL + Cc)” next to “Cc < 0.5·CL”? | Method | Id7/Id8 <= Cc/(Cl+Cc). btw the Cc<0.5Cl is not arbitrary since my final design has Cc = 2pF for Cl = 3pF |
| Notes p. 2, step ⑤: what do the red note on the gds ratio and the “100 : 1” note say? | Method | G\_dB1 = 2 G\_dB2 for first stage and second stage gain share in two stage miller ota. can differ Av1:Av2 = 100:1 in terms of V/V i think |
| Notes p. 2, step ⑨: what are the “×20” factor and the word after it in “gds M3,4 = gds M1,2 ×20”? | Method | ball and tbh idk why x20 perhaps something to do w revision |
| Notes p. 2, Op-Amp Specs: is the bias current 10 µA or 12 µA? | Method | 12uA |
| Fig. 2: the tail current sources of M1/M2 and M3/M4 have no labels. Which names do you use? | Ontology & conventions | M6,M7,M8 left to right like how i draw on p2 and p3 |
| Fig. 2: which node does the CMFB output (M23/M25 side) drive? Are these the gates of M15/M16? | Ontology & conventions | not sure, look closely to the image. Claude (zoom of Fig. 2): the M23/M25 drain node runs to the shared gate line of M15/M16, so VCMFB drives the M15/M16 gates. |
| Is the bias generator for VB1–VB7, with the Monticelli replicas, in scope for this note? | Ontology & conventions, Class-AB operation | yes and this wasnt covered in my note befor ebut i want these to be analyzed too |
| Is the LED pulsed or DC? This sets the SR spec. Table 5 gives no SR. | Budget & gain split | not sure Claude (proposal, read 2026-12-24): the proposal specifies sine signals of 0.5–20 Hz and gives no pulse width. Design for a continuous signal. SR is then not a driver. If the LED is pulsed at 25 kΩ, use I\_T ≥ 6.4 µA. |
| Fig. 2 input gates: the drawing ties the gates of M2 and M3 to VCM. INN drives only M1 and INP drives only M4. Is this pseudo-differential input intended? A standard complementary input has M2 gate = INP and M3 gate = INN. | Ontology & conventions (blocks the DM half circuit) | Resolved by Zhou et al. Fig. (b): both pairs take Vin/Vip. v2 redraw: M2 gate = INP, M3 gate = INN. VCM is only the CMFB reference. |
| Lower drains: the drawing gives M2 drain → Y1 (M15 side) and M1 drain → Y2 (M16 side). The proposal chopper text says “M1 drain + M15 drain” and “M2 drain + M16 drain”. Which is correct? | Ontology & conventions | The drawing is correct (M2 → Y1, M1 → Y2). With M2 = INP it is the only working routing. Fix the proposal chopper text. |
| Tail names: Fig. 2 already uses M6, M7 and M8 in the folded cascode. Which new names do the tail sources and the bias reference take? Proposal: M26 (bias reference), M27 (PMOS-pair tail), M28 (NMOS-pair tail), left to right as on p. 2–3. | Ontology & conventions | Accepted by James: M26 bias reference, M27 PMOS-pair tail, M28 NMOS-pair tail. |
| IBIAS\_OTA direction: does the harness source current into the pin (v3 assumes this, into diode M26) or sink it? | Ontology, bias network | yes it sources current into the pin via internal soc with 1uA configurable bias current source |
| SC-CMFB clocks: reuse the chopper NOV-CLK phases φ1/φ2 (v3 assumes this), or a separate clock? | Class-AB operation, Noise | tbh if using chopper nov-clk can work just use it |
| What is the compliance voltage of the SoC IBIAS source? Headroom (H9) needs VDD − V\_GS26 − I\_REF·R9 above it. | Bias network, headroom (H9) | Not stated in the repos (checked 2026-12-23). sky130\_ocd\_chipalooza: slot ibias0/ibias1 come from the biasgen2 IDAC sources (idac1\_source, idac2\_source) through analog\_pswitch\_small in CURRENT\_MODE, so the pin gets sourced current through a PMOS source plus a PMOS switch. The biasgen2 netlist is not in the repo (empty dependency). Keep H9 as \[L\]; check it in simulation with the harness models. |
| What load connects to OUTP/OUTN (ADC sample cap, buffer, pad)? P4 uses C\_ext = 5 pF per output. Each added 5 pF increases gm\_out min at the binding step by about 14 %. | P4 | Partly answered by the proposal: the outputs go directly to pads (Table 4), then to the board and an oscilloscope (Table 6). There is no buffer. The proposal gives no capacitance. Class-AB section 8 uses 25 pF external \[A\]. Open: measure or confirm this value. |
| Do you accept v4 (TIA\_core\_v4.drawio) as the netlist base? It adds M43, M44, R18 and R19, and changes M21/M22 to PMOS sources into X1/X2. This corrects the CMFB polarity. | All sections | yes |
| Which correction do you want for the pad load: I\_Q = 54 µA, or 10 kΩ in series at each output pad? | Budget & gain split | not sure Claude: provisional target \[A\] is I\_Q = 54 µA (gm\_out = 1.08 mS, R\_Z = 1.85 kΩ). With 25 pF at each pad, the model gives PM = 61.7° nominal and 57.4° worst PVT. The sections keep 27.6 µA until P7. P7 sets I\_Q, C\_C and I\_T together after the noise section. |
| Which slot do you use? The TIA has four analog pins (IINP, IINN, VOUTP, VOUTN). The harness gives 1 to 3 dedicated analog pads for each slot (sky130\_ocd\_chipalooza README and config.txt). | Output load, C\_x | analog pin uses IINP and IINN. i think the VOUTP and VOUTN can be places to one analog pad and one analog bus Claude: connect VOUTP and VOUTN to two analog bus lines (the harness has analog\_bus0 to analog\_bus3). One pad and one bus line give unequal loads. Unequal loads convert common-mode errors into differential errors. Use the two dedicated pads for IINP and IINN. |
| IRN: do you specify 30 pArms at I\_cancel = 0, with a separate relative-noise limit for the IDAC? With cancellation, the IDAC reference mirror adds 730 pA (31 µA) and 2186 pA (93 µA). | Noise, proposal Table 5 | tbh is 30pArms even normal tho lol. i want to know fromyour perspective Claude: 30 pArms is a normal value. Published PPG circuits: 5.6 pA (Zhou, our reference), 3.2 to 25 pA (TI AFE4403, 0.1–20 Hz), 64 pA and 260 pA. Keep 30 pA at I\_cancel = 0. Zhou and TI use a pulsed LED and subtract an ambient sample. If the IDAC current is the same in both samples, the subtraction also removes the slow IDAC noise. Our continuous readout does not do this. Give this item to the IDAC owner. |
| Do you accept R1 = R2 = 0? The tail resistors do not decrease DM noise, and they do not fit in H1 and H2. | Degeneration, headroom | yeah we can remove the r1 and r2 if no benefit is given Claude: accepted. R1 = R2 = 0. The v5 drawing does not contain R1 and R2. |
| Can V\_CM follow VDD/2? At VDD = 3.0 V and −40 °C, the PMOS input pair needs V\_CM ≤ 1.6 V. Table 5 permits 1.75 V. | Headroom (H1) | hmm tbh i think we can follow vdd/2 = vcm Claude: accepted. V\_CM = VDD/2, thus 1.50 V at VDD = 3.0 V and 1.80 V at 3.6 V. Table 5 (1.55–1.75 V) needs a change. Update 2026-12-25: with all v5 corners, the limit is 1.55 V at 3.0 V, not 1.6 V. A constant 1.65 V fails at 3.0 V, −40 °C, ss and sf. |
| Do you accept the P7 netlist changes? The split changes from 7 / 2 to 4 / 5 µA. M45–M48 and R20 are new. R16 and R17 are removed. | All sections, v5 drawing | Accepted by James, 2026-12-24. TIA\_core\_v5.drawio shows these changes. |
| Do you accept the 280 kΩ unit resistor? With 375 kΩ, the output common mode moves to 1.74 V at sf, −40 °C, 3.0 V and high R. | Device lookup, v5 drawing | James accepted v5 and asked about the resistor noise. Claude: keep the poly resistors. The OTA noise is 28.3 nV/√Hz with them and 40.4 nV/√Hz without them. A pseudo-resistor has 2.3 times more current noise at the same current. |
| How do you prevent the four unstable R\_F and C\_F code pairs: with the decoder, or with a limit in the user documentation? | Proposal Tables 1 and 2 | James: not sure. Claude recommends one gate for each bit: CF switch = CF\_SEL OR (NOT RF\_SEL). All 16 code pairs then have PM above 60° (Independent review section). The owner of the digital logic must confirm this. |
| Which PDK variant does the shuttle use, sky130A or sky130B? James plans to use sky130B. The harness repository names only sky130A. | Layout, extraction | Open: ask the Chipalooza organizers. The v5 schematic is correct for both variants. Only layout extraction changes (Derivation, sky130A and sky130B section). |

## Section status

| Section | Tab | Status |
| --- | --- | --- |
| Method | Derivation | Done with v5 (×20 factor unknown, not used) |
| Ontology & conventions | Derivation | Done with v5; headroom equations updated |
| Small-signal | Derivation | Done; all numbers calculated again with v5 (2026-12-25) |
| Phase margin & compensation | Derivation | Done; all tables calculated again with v5 (2026-12-25) |
| Class-AB operation | Derivation | Done; ngspice results of v5 replace the EKV model (2026-12-25) |
| Noise/offset/ripple | Derivation | Done; all numbers calculated again with v5 (2026-12-25) |
| Budget & gain split | Derivation | Done; transistor-level check complete |
| Device lookup queries | Derivation | Done; W and L included |
| LUT expansion spec | LUT expansion spec | Done; HV tables generated and checked |
| Switched simulation | Derivation | Done with estimated parasitics; extraction waits for the layout |
| Independent review | Derivation | Done; includes the v5 audit of all sections (2026-12-25) |

# Derivation

This tab contains the sizing derivation for the v5 TIA core (TIA\_core\_v5.drawio). All sections use the v5 currents, sizes and resistors. The Independent review section lists the changes from the earlier versions.

Tags: \[K\] known, \[A\] assumed, \[D\] derived, \[L\] lookup-pending.

## Method

The gm/Id procedure of the PGA notes (steps ①–⑮, pages 2–3) is the base. The order of the steps stays the same. The specs that drive each step change for the Fig. 2 TIA core.

The square-law steps (page 2, ④–⑥, ⑦, ⑩) are not used. The gm/Id step ① uses only the PM rule from square-law step ①.

The PGA values in the second column come from the PGA notes. They are \[K\] for the PGA only. They do not apply to this design.

### Step map

| # | PGA step (value from notes) | PGA spec served | Fig. 2 equivalent | Fig. 2 spec \[K\] (Table 5) | Status |
| --- | --- | --- | --- | --- | --- |
| ① | Set PM, GBW, CL; get Cc = 1.5 pF | PM 75°, GBW 8 MHz, CL 3 pF | Set C\_C = CZ1 + CZ2 per side from the TIA loop. Use crossover f\_c = β\_HF·GBW and C\_L,eff = (CF in series with C\_in) + C\_ext + C\_SC. v5: C\_C = 8 pF, GBW = 1.91 MHz. | PM ≥ 50° min, 60° typ; C\_PD 10–75 pF; CF 5–35 pF; RF 25 kΩ–2 MΩ | Changes |
| ② | gm1,2 = 2π·Cout·GBW, Cout = 1.1·Cc; 82.94 µS | GBW | gm\_in = gm1 + gm3 = 2π·GBW·C\_C. GBW is \[D\] from the Graeme condition. Table 5 does not give it. | No GBW in Table 5 | Changes |
| ③ | gm/Id = 16 for noise; I7 = 5.18 µA; SR = 3.14 V/µs | Noise, SR 2 V/µs | Set input-pair gm/Id from white noise. The chopper removes 1/f noise. Get I\_tail,P and I\_tail,N. Check internal SR = I\_avail/C\_C. | IRN ≤ 30 pArms; no SR in Table 5 | Changes |
| ④ | Gain error = 1/(A·β), β = 1; 0.003 % | Gain 90 dB | Use loop gain T = A·β(s). At DC, β ≈ 1 because the photodiode shunt resistance ≫ RF. Gain error and THD fall as T at 20 Hz increases. | A\_OL ≥ 75 dB min, 90 dB typ; THD < 1 % typ | Carries over |
| ⑤ | Av1 = 2·Av2; realistic Av1 = 681, Av2 = 340 | Gain | Split A1 and A2 with A1 (dB) = 2 × A2 (dB). RF does not load stage 2 at DC, because RF ends at the virtual ground. v5: 81.8 dB + 39.4 dB. | A\_OL ≥ 75 dB min, 90 dB typ | Replaced |
| ⑥ | L1,2 from gm/(gds1 + gds2) = Av1; max L 3 µm (LV) | Gain | Get the minimum gm/gds per device from R\_o1 of the folded cascode: M1–M8, M13–M16. | A\_OL | Changes |
| ⑦ | W1,2 from ID/W; W = 20 µm | — | Get W from ID and ID/W in the HV LUT. v5: M1, M2 = 13.7 × 4 µm; M3, M4 = 5.0 × 4 µm (W × units). | — | Done with the LUT |
| ⑧ | DC point M1,2: Vov = 70 mV, VGS = 0.425 V | ICMR | Check that both input pairs stay ON at V\_CM = VDD/2, VDD = 3.0 V, −40 °C. Include VSB of M1–M4. v5: V\_CM must be 1.30–1.55 V at 3.0 V. | V\_CM 1.55–1.75 V; VDD 3.0–3.6 V; −40 to 85 °C | Changes |
| ⑨ | Mirror load M3,4: gm/Id = 12 < input pair | Noise, gain | Size the folding sources M5/M6, M15/M16 at low gm/Id for noise. Size the cascodes M7/M8, M13/M14 for headroom and the folding-node pole. | IRN | Changes |
| ⑩ | ID of M5: gm5 = 10·gm1 (no Rz) or 2·gm1 (with Rz); 13.8 µA | PM | Get gm\_out of M17–M20 from p2 at the C\_PD = 75 pF, 25 kΩ/35 pF step. Get I\_peak from the swing into RF. v5: PM sets I\_Q = 48 µA; I\_peak is only 31 µA. | PM; swing 2.4–3.1 Vpp diff | Changes |
| ⑪ | Rz = 1/gm5; 6028 Ω | PM | Set RZ1/RZ2 = 2/gm\_out at I\_Q (2.08 kΩ). Check PM at I\_peak, because gm\_out changes with output current. | PM | Changes |
| ⑫ | M5 W, L from Av2 = 340 (LV gives 84) | Gain | Get W of M17–M20 from the HV LUT at L = 0.8 µm. Add the translinear rule: each replica uses the same L and current density as the device that it copies. | — | Done with the LUT |
| ⑬ | gds7 from CMRR = 1000; gds7 = 2.01 µS | CMRR | Replace with the CMFB loop (SC-CMFB sense, M43, M44, M21, M22): loop gain, bandwidth and PM through two stages, and the two latch conditions. | No CMRR in Table 5 | Replaced |
| ⑭ | Tail M7: gm/Id = 10, ID = 5.18 µA | CMRR, SR | Size the tails M27 and M28 from I\_T = 6 µA and headroom. Fig. 2 gives them no labels. | — | Changes |
| ⑮ | Mirrors M6, M8: L = L7, W ratio = current ratio | Bias | Bias network for VB1–VB6, VB1T, VB4T and the Monticelli replicas: M26, M29–M42, M45–M48. Fig. 2 does not show it. | — | Done |

### Steps that do not carry over

**z = 10·GBW ⇒ gm5 = 10·gm1.** This rule comes from z = gm5/Cc and GBW = gm1/Cc with no Rz. In Fig. 2, RZ1/RZ2 move the zero, so the ratio rule does not apply. In class AB, gm\_out changes with output current, so the zero moves with the signal. Set RZ at Iq. Check PM at I\_peak.

**Cc ≥ 0.22·CL.** This rule needs a fixed CL and gm5 = 10·gm1. In the TIA, C\_L,eff changes with CF and C\_PD. The loop crosses over at β\_HF·GBW, not at GBW. Use this condition, with k from the PM target \[A\]:

```latex
\frac{g_{m,out}}{C_{L,eff}} \ge k \, \beta_{HF} \, \frac{g_{m,in}}{C_C}, \qquad \beta_{HF} = \frac{C_F}{C_F + 2C_{PD} + C_x}
```

β\_HF is largest at C\_PD = 10 pF, CF = 35 pF \[K, Table 5\]. But k is much larger at C\_PD = 75 pF, because the feedback zero then supplies less phase. In v5, the step C\_PD = 75 pF, 25 kΩ/35 pF sets gm\_out \[D: Phase margin section 4\].

**SR = I7/Cc.** v5 has two tails and one folding branch per side. The slew current is I\_T = 6 µA for each side, thus SR = 0.75 V/µs \[D\]. Table 5 gives no SR. Derive an SR spec only if the LED is pulsed.

**M3/M4 from ICMR.** In the PGA, M3/M4 were the mirror load, and ICMR set them. In v5, M3/M4 are the NMOS input pair. The TIA holds the input CM at V\_CM = VDD/2 (accepted by James). Thus ICMR does not set the sizes. But the PMOS pair limits V\_CM at low supply: Noise section 5 gives the limit. Do not add gm equalization.

**CMRR from gds7·Rss.** Table 5 gives no CMRR. The input CM is constant, and the CMFB loop sets the output CM. The CMFB loop design replaces the CMRR step. v5 uses a switched-capacitor sense, so there is no resistive load on the output.

**Av1 = 2·Av2** (V/V). v5 uses the dB form of the rule: A1 (dB) = 2 × A2 (dB). James gave this form in Design state. The result is 81.8 dB and 39.4 dB. The Budget section gives the split.

**Max L = 3 µm and max gm/gds = 442 V/V (step ⑥).** These limits belong to the IHP LV devices. The SKY130 HV devices have other values: in v5, gm/gds is between 32 (M15) and 2689 (M3) at L = 0.8 to 4 µm \[D: ngspice\].

### Unclear lines in the notes

The four lines below were not clear. James answered them in the Open questions table of Design state. The source of the “×20” factor stays unknown, and v5 does not use it:

1. Page 2, Op-Amp Ontology, red notes: the rule with “≤ Cc/(CL + Cc)” next to “Cc < 0.5·CL”.
2. Page 2, step ⑤, red note above “usually Av1 = 2·Av2”: the gds ratio and the “100 : 1” note.
3. Page 2, step ⑨: the “×20” factor in “gds M3,4 = gds M1,2 ×20” and the word after it.
4. Page 2, Op-Amp Specs: “Bias Current = 10 µA” with “12?” above it.

## Ontology & conventions

This section fixes the names, currents and models for the v5 netlist (TIA\_core\_v5.drawio). All later sections use these names. M21 and M22 are PMOS sources into X1 and X2. M45–M48 and R20 make the gate voltages VB4T and VB1T for the tails M27, M28 and for M39, M42. The Device lookup section contains all sizes.

### Device ontology

“Chopped” means that the device is before the demodulator. Its 1/f noise and offset move to f\_chop. “No” means that its 1/f noise and offset stay in the signal band.

| Device | Type | Block | Role | Metrics it sets | Chopped |
| --- | --- | --- | --- | --- | --- |
| M1, M2 | PMOS | Input | PMOS input pair: M1 (INN) → Y2, M2 (INP) → Y1 | gm\_in, GBW, A1, white noise, input C | Yes |
| M3, M4 | NMOS | Input | NMOS input pair: M3 (INN) → X2, M4 (INP) → X1 | gm\_in, GBW, A1, white noise, input C | Yes |
| M27 | PMOS | Input | PMOS-pair tail, I\_T,P | SR, gm of M1/M2, input headroom | Yes (CM only) |
| M28 | NMOS | Input | NMOS-pair tail, I\_T,N | SR, gm of M3/M4, input headroom | Yes (CM only) |
| M5, M6 + R3, R4 | PMOS | Folded cascode | Upper folding sources, I\_S | Noise (5 % of the chopped power), R\_o1, X headroom | Yes |
| M7, M8 | PMOS | Folded cascode | Upper cascodes, carry I\_C | A1, folding-node pole, X and A headroom | No |
| M9, M11 | PMOS | Monticelli | Floating PMOS, gate VB5 | Iq, minimum class-AB current, battery resistance r\_F | No |
| M10, M12 | NMOS | Monticelli | Floating NMOS, gate VB6 | Iq, minimum class-AB current, battery resistance r\_F | No |
| M13, M14 | NMOS | Folded cascode | Lower cascodes, carry I\_C | A1, folding-node pole, Y and B headroom | No |
| M15, M16 + R5, R6 | NMOS | Folded cascode | Lower folding sinks, I\_K | Noise, R\_o1, Y headroom | Yes |
| M21, M22 + R7, R8 | PMOS | CMFB | CMFB injection sources into X1, X2, I\_J. M43 + R18 (NMOS) and M44 + R19 (PMOS diode) drive the gates | CM loop gain, CM correction range, noise | Yes |
| M17, M19 | PMOS | Output | Push-pull PMOS; gates A1, A2 | A2, p2, upper swing, Iq, THD, power | No |
| M18, M20 | NMOS | Output | Push-pull NMOS; gates B1, B2 | A2, p2, lower swing, Iq, THD, power | No |
| CZ1–CZ4, RZ1, RZ2 | C, R | Output | Split-Miller compensation | GBW, PM, zero, SR | No |
| C1a, C1b, C2a, C2b, S1–S6 | C, switch | SC-CMFB | Output-CM sense and level shift | Output CM, CM loop, output load C, clock feedthrough | No (CM) |
| M26 + R9 | NMOS | Bias | VB4 reference from IBIAS\_OTA | All NMOS sink currents | — |
| M29, M30 + R10, R11 | NMOS, PMOS | Bias | VB1 leg | All PMOS source currents | — |
| M31–M33 + R12, R13 | NMOS, PMOS, PMOS | Bias | VB2 wide-swing leg | X headroom, M5 saturation margin | — |
| M34–M36 + R14, R15 | PMOS, NMOS, NMOS | Bias | VB3 wide-swing leg | Y headroom, M15 saturation margin | — |
| M37–M39 | PMOS, PMOS, NMOS | Bias | VB5 Monticelli replica | Iq of M17, M19 | — |
| M40–M42 | NMOS, NMOS, PMOS | Bias | VB6 Monticelli replica | Iq of M18, M20 | — |
| M45–M48 + R20 | PMOS, NMOS, NMOS, PMOS | Bias | VB4T and VB1T references for devices without source resistors | Currents of M27, M28, M39, M42 | — |

### Node names

| Node | Connects | Role |
| --- | --- | --- |
| INP, INN | Gates of M2, M4 / M1, M3 (after the input chopper) | OTA inputs |
| SP, SN | M27 drain + M1/M2 sources; M28 drain + M3/M4 sources | Pair common sources |
| X1, X2 | M5/M6 drains, M7/M8 sources, M4/M3 drains, M21/M22 drains | Upper summing nodes (demodulator here) |
| Y1, Y2 | M15/M16 drains, M13/M14 sources, M2/M1 drains | Lower summing nodes (demodulator here) |
| A1, A2 | M7/M8 drains, M9/M11 sources, M10/M12 drains, M17/M19 gates, CZ1/CZ3 | PMOS output gates |
| B1, B2 | M13/M14 drains, M9/M11 drains, M10/M12 sources, M18/M20 gates, CZ2/CZ4 | NMOS output gates |
| Z1, Z2 | CZ1–CZ2–RZ1 and CZ3–CZ4–RZ2 | Miller mid nodes |
| OUTP, OUTN | M17/M18 drains; M19/M20 drains | Outputs |
| VCMFB | C1a/C1b mid node, S3, M43 gate. (M44 gate and drain, M21/M22 gates: node VPJ) | CMFB control |
| SCP, SCM, SCN | C2a/C2b plates | Switched-C nodes |

### Branch currents

All currents are quiescent, with zero DM input. I\_Dk is the drain current of Mk.

| Symbol | Definition | Tag |
| --- | --- | --- |
| I\_REF | IBIAS\_OTA into M26; 1 µA nominal, configurable | \[K\] |
| I\_T,P | Tail current of M27 | \[D\] 6 µA = gm\_in/(gm/Id) |
| I\_T,N | Tail current of M28 | \[A\] 6 µA; equal to I\_T,P for a simple bias |
| I\_S | Current of M5 = M6 | \[A\] 4 µA; below the low-side latch limit of 6 µA |
| I\_C | Cascode branch current per side (M7, M13) = floating-pair current I\_F | \[D\] |
| I\_K | Current of M15 = M16 | \[D\] 9 µA = I\_C + I\_T,P/2 |
| I\_J | CMFB injection current of M21 = M22 | \[D\] 5 µA = I\_C + I\_T,N/2 − I\_S |
| I\_9, I\_10 | Split of I\_F between M9 and M10 | \[D\] from the translinear loops |
| I\_Q | Current of M17–M20 at zero output current | \[D\] 48 µA = 8·I\_B |

### KCL at the summing nodes

```latex
\begin{aligned}
X_1:&\; I_S + I_J = I_{D4} + I_C & X_2:&\; I_S + I_J = I_{D3} + I_C \\
Y_1:&\; I_C + I_{D2} = I_K & Y_2:&\; I_C + I_{D1} = I_K \\
A_1 \to B_1:&\; I_C = I_9 + I_{10} & A_2 \to B_2:&\; I_C = I_{11} + I_{12}
\end{aligned}
```

With I\_D1 = I\_D2 = I\_T,P/2 and I\_D3 = I\_D4 = I\_T,N/2:

```latex
I_C = I_K - \tfrac{1}{2} I_{T,P} \quad [D] \qquad\qquad I_S + I_J = I_K - \tfrac{1}{2} I_{T,P} + \tfrac{1}{2} I_{T,N} \quad [D]
```

The CMFB sets I\_J so that the second equation holds. I\_J is 5 µA of the 9 µA. This share is large, because the latch conditions need I\_S < 6 µA (Budget section).

A cascode must not cut off when one pair takes its full tail current during slewing. This gives two conditions \[D\]:

```latex
I_S + I_J > I_{T,N} \qquad\qquad I_K > I_{T,P}
```

### Headroom stacks

Conditions: VDD = 3.0 V \[K\] (Table 5 minimum), −40 °C \[K\], V\_CM = VDD/2 = 1.5 V. In v5, each source resistor of a 1 µA unit has a drop of 0.28 V. R7 and R19 have a drop of 0.11 V \[D\]. M27, M28, M39 and M42 have no source resistors. Noise section 5 gives the simulated margins.

```latex
\begin{aligned}
&(H1)\ \text{PMOS input:} && V_{SG1} \le V_{DD} - V_{CM} - V_{SDsat,27} = 1.50\,\text{V} - V_{SDsat,27} \\
&(H2)\ \text{NMOS input:} && V_{GS3} \le V_{CM} - V_{DSsat,28} = 1.50\,\text{V} - V_{DSsat,28} \\
&(H3)\ \text{Upper column:} && V_{SG17} \ge I_S R_3 + V_{SDsat,5} + V_{SDsat,7} \\
&(H4)\ \text{Lower column:} && V_{GS18} \ge I_K R_5 + V_{DSsat,15} + V_{DSsat,13}, \quad V_{X1} \le V_{DD} - I_J R_7 - V_{SDsat,21} \\
&(H5)\ \text{Battery:} && V_{A1} - V_{B1} = V_{DD} - V_{SG17} - V_{GS18} > 0, \ \text{with M9, M10 saturated} \\
&(H6)\ \text{Output:} && V_{SDsat,17}(I_{pk}) \le 3.0 - 1.5 - 0.775 = 0.725\,\text{V}, \quad V_{DSsat,18}(I_{pk}) \le 1.5 - 0.775 = 0.725\,\text{V} \\
&(H7)\ \text{VB5, VB6 legs:} && V_{SG37} + V_{SG38} \le V_{DD} - V_{DSsat,39}, \quad V_{GS40} + V_{GS41} \le V_{DD} - V_{SDsat,42} \\
&(H8)\ \text{VB2 leg:} && I_B (R_{13} + R_{12}) + V_{SD32} + V_{SG33} + V_{DSsat,31} \le V_{DD} \quad \text{(VB3 leg: same form)} \\
&(H9)\ \text{VB4 reference:} && V_{DD} - V_{GS26} - I_{REF} R_9 \ge \text{compliance of the SoC current source}
\end{aligned}
```

The swing in (H6) is \[D\]: 3.1 Vpp differential \[K\] gives 0.775 V peak on each output around V\_CM = 1.50 V.

(H1) is the tightest condition at −40 °C. At sf, M27 has 68 mV more than V\_SDsat. (H3) is next, with 77 to 87 mV at M5 \[D: ngspice\].

S1, S5 pass the full output swing, S2, S6 pass V\_CM and S4 passes VB4. Use transmission gates for all six switches \[A\]: these voltages are near mid-rail.

### DM half-circuit model

- In DM, SP, SN, VCMFB, VCM and all VB nodes are AC ground.
- The OUTP half takes v\_INP = v\_id/2 on M4 (into X1) and on M2 (into Y1). Both currents reach A1/B1 with the same sign. Thus g\_m,in = g\_m2 + g\_m4 \[D\].
- M7 and M13 pass the signal current to A1/B1 with a gain of about 1. X1 and Y1 add the poles g\_m7/C\_X1 and g\_m13/C\_Y1.
- M9 ‖ M10 joins A1 and B1 with r\_F ≈ 1/(g\_m9 + g\_m10). If r\_F ≪ R\_o1, then v\_A1 ≈ v\_B1. Model A1/B1 as one node with R\_o1 and C\_1 = C\_gs17 + C\_gs18 + C\_d7 + C\_d13 + the Monticelli capacitances.
- The output stage has g\_m,out = g\_m17 + g\_m18 and R\_o2 = r\_o17 ‖ r\_o18 ‖ R\_L. C\_C = CZ1 + CZ2 goes from A1/B1 to Z1, and RZ1 goes from Z1 to OUTP.
- DM symmetry gives v\_INN = −v\_INP. Thus the half circuit is a single-ended inverting TIA from node IN (= IINN) to OUTP, with RF ‖ CF from OUTP to IN.
- The photodiode between IINP and IINN becomes 2·C\_PD from IN to ground. C\_x adds the OTA gate C, the IDAC output C and the chopper switch C. Thus C\_in = 2C\_PD + C\_x \[D\].
- C1a goes from OUTP to VCMFB, which is AC ground in DM. C2a joins C1a in φ1. For v5, C\_ext = 30 pF \[A\], C\_SC = 2 pF \[A\] and C\_2 = 0.25 pF \[A\]. C\_L,eff is 36 to 61 pF over the ten R\_F, C\_F and C\_PD steps \[D\]. The output load is:

```latex
C_{L,eff} = \frac{C_F\, C_{in}}{C_F + C_{in}} + C_{ext} + C_{SC} \;(+\,C_2 \text{ in } \varphi_1) \quad [D]
```

- The chopper is ideal in this model. Its switch R and C add to C\_x, C\_X1 and C\_Y1.

## Small-signal

This section derives the gain, poles, zero and loop gain of the DM half circuit by nodal analysis. Sympy gives the exact reduced transfer function. A full 9-node model checks every closed form (table at the end).

### First-stage gain A1

The degeneration resistors raise each current-source resistance by (1 + g\_m·R) \[D\]:

```latex
\begin{aligned}
R_{S5} &= r_{o5}(1+g_{m5}R_3) + R_3, \quad R_{S15} = r_{o15}(1+g_{m15}R_5) + R_5, \quad R_{S21} = r_{o21}(1+g_{m21}R_7) + R_7 \\
R_X &= r_{o4} \parallel R_{S5} \parallel R_{S21}, \qquad R_Y = r_{o2} \parallel R_{S15} \\
R_{up} &= (1+g_{m7}r_{o7})R_X + r_{o7}, \qquad R_{dn} = (1+g_{m13}r_{o13})R_Y + r_{o13} \\
R_{o1} &= R_{up} \parallel R_{dn}, \qquad A_1 = g_{m,in} R_{o1}, \qquad g_{m,in} = g_{m2} + g_{m4}
\end{aligned}
```

Values for v5 \[D: these equations with gm, gmb and gds from the ngspice operating point, tt, 27 °C, 3.3 V\]:

| Quantity | Value |
| --- | --- |
| gm\_in = gm2 + gm4 | 48.2 + 44.4 = 92.6 µS |
| R\_S5 / R\_S21 / R\_S15 | 7.9 / 10.4 / 1.9 MΩ |
| R\_X / R\_Y | 4.2 / 1.3 MΩ |
| R\_up / R\_dn | 744 / 146 MΩ |
| R\_o1 | 122 MΩ |
| A1 | 81.1 dB |

The lower branch sets R\_o1. M15 (gm/gds = 32) and M13 (gm/gds = 84) are the two weak devices. A longer M15 or M13 increases A1. A longer M5 or M7 has only a small effect. \[D\]

Validity: the Monticelli resistance r\_F = 1/(g\_m9 + g\_m10) = 10 kΩ ≪ R\_o1. If g\_m9 : g\_m10 changes from 1 : 1 to 3 : 1, A0 decreases by 2.7 dB. At 19 : 1, A0 decreases by 4.2 dB \[D: 9-node model\]. A0 has more than 12 dB of margin at the worst corner. For g\_m7 and g\_m13, use g\_m + g\_mb, because the cascode sources are not at their bulk potential.

### Second-stage gain A2 and output loading

```latex
A_2 = g_{m,out} R_{o2}, \quad g_{m,out} = g_{m17} + g_{m18}, \quad R_{o2} = r_{o17} \parallel r_{o18} \parallel R_{L,DC}, \quad R_{L,DC} = R_F + R_{in}
```

R\_in = R\_sh/2 ‖ r\_IDAC is the resistance from node IN to ground. It is much larger than R\_F and r\_o, so A2 ≈ g\_m,out·(r\_o17 ‖ r\_o18) \[D\]. For v5, A2 = 972 µS / 10.4 µS = 93.6 = 39.4 dB \[D\].

R\_F does not load the output at DC, because the far end of R\_F is node IN, not ground. A0 is thus the same for all R\_F steps. The simulation gives 121.2 dB for all ten steps. \[D: ngspice\]

At high frequency, the feedback branch loads the output as C\_F in series with C\_in. This load enters C\_L,eff (Ontology section).

### Exact reduced transfer function

The reduced model has three nodes: node 1 (A1/B1 merged), Z1 and OUTP. Sympy gives the exact result \[D\]: In this section, p, z and GBW are in rad/s. In all other sections, f\_p, f\_z and GBW are in Hz, which is the rad/s value divided by 2π. C\_1 is the capacitance at the output gates. C\_SC and C\_1a are the CMFB sense capacitors.

```latex
\begin{aligned}
H(s) &= \frac{g_{m,in}\,g_{m,out}\left[1 - s\,C_C\left(\frac{1}{g_{m,out}} - R_Z\right)\right]}{a_0 + a_1 s + a_2 s^2 + a_3 s^3} \\
a_0 &= G_1 G_L \\
a_1 &= C_C\,g_{m,out} + C_C(G_1 + G_L) + C_1 G_L + C_L G_1 + C_C G_1 G_L R_Z \\
a_2 &= C_1 C_C + C_1 C_L + C_C C_L + R_Z\,C_C\,(C_1 G_L + C_L G_1) \\
a_3 &= C_1 C_C C_L R_Z
\end{aligned}
```

Here G\_1 = 1/R\_o1, G\_L = 1/R\_o2, C\_C = CZ1 + CZ2, C\_1 = C\_A + C\_B + C\_gd17 + C\_gd18 and C\_L = C\_L,eff.

### Poles, zero and pole splitting

```latex
\begin{aligned}
A_0 &= \frac{g_{m,in}\,g_{m,out}}{G_1 G_L} = A_1 A_2 \\
p_1 &\approx \frac{a_0}{a_1} \approx \frac{1}{R_{o1}\,R_{o2}\,g_{m,out}\,C_C}, \qquad GBW = A_0\,p_1 = \frac{g_{m,in}}{C_C} \\
p_2 &\approx \frac{g_{m,out}\,C_C}{C_1 C_C + C_1 C_L + C_C C_L} \;\xrightarrow{C_C \gg C_1}\; \frac{g_{m,out}}{C_L} \\
p_3 &\approx \frac{1}{R_Z\,C_1}, \qquad z = \frac{1}{C_C\left(1/g_{m,out} - R_Z\right)}
\end{aligned}
```

Pole splitting: the Miller factor g\_m,out·R\_o2 multiplies C\_C at node 1, so p1 falls. The same C\_C couples node 1 to the output, so p2 rises toward g\_m,out/C\_L.

Validity:

- p1 is valid when the term C\_C·g\_m,out dominates a1.
- p2 is valid when p3 ≫ p2. In v5, p3 is approximately 90 times p2, so the p2 formula agrees with the 9-node model. \[D\]
- If R\_Z > 1/g\_m,out, the zero moves to the left half plane. g\_m,out changes with output current in class AB, so the zero also moves. Check the PM at peak output current.

### Folding-node poles with the demodulator switch

The demodulator switch R\_sw sits between X1 and the M7 source (node X1'). The same holds for Y1 and M13 \[D\]:

```latex
p_X \approx \frac{1}{\left(R_{sw} + 1/g_{m7}\right) C_X + C_{X'}/g_{m7}}, \qquad p_Y \approx \frac{1}{\left(R_{sw} + 1/g_{m13}\right) C_Y + C_{Y'}/g_{m13}}
```

C\_X = C\_d5 + C\_d4 + C\_d21 + half the switch C, and C\_X’ = C\_s7 + half the switch C. Validity: R\_X ≫ R\_sw + 1/g\_m7.

For v5, C\_X = 136 fF, C\_X’ = 214 fF, C\_Y = 163 fF and C\_Y’ = 151 fF \[D: HV LUT; 0.1 pF of switch C on each node, A\]. With R\_sw = 3 kΩ \[A\], f\_pX = 41 MHz and f\_pY = 43 MHz \[D\]. The hand budget and the Sheet use f\_pX = 21 MHz \[A\]. That value is conservative, because layout parasitics are not known.

### Monticelli doublet

The A1–B1 differential mode gives a pole–zero doublet. In v5 it is near 2.6×10^7 rad/s, and it almost cancels when CZ1 = CZ2. A 2 : 6 split of CZ1 : CZ2 changes the PM by +1.7° \[D: 9-node model\]. Keep CZ1 = CZ2 \[A\].

### TIA loop gain

Break the loop at the OTA gate. T(s) = v\_IN / v\_test \[D\]:

```latex
T(s) = A(s)\,\beta(s), \qquad \beta(s) = \frac{1 + s R_F C_F}{\left(1 + R_F/R_{in}\right) + s R_F\left(C_F + C_{in}\right)}, \qquad C_{in} = 2C_{PD} + C_x
```

- β(0) = R\_in/(R\_in + R\_F) ≈ 1. At high frequency, β\_HF = C\_F/(C\_F + C\_in).
- Evaluate A(s) with C\_L,eff, which contains C\_F in series with C\_in.
- In the signal band, T(f) ≈ GBW/f, so the gain error is about f/GBW. This needs f > p1/2π.
- The crossover is f\_c ≈ β\_HF·GBW when f\_c ≫ 1/(2π R\_F C\_F).

### Verification

The check uses the v5 operating point (tt, 27 °C, 3.3 V): g\_m,in = 92.6 µS, g\_m,out = 972 µS, C\_C = 8 pF, C\_1 = 0.18 pF, R\_Z = 2.083 kΩ, R\_sw = 3 kΩ \[A\], C\_ext = 30 pF \[A\], C\_x = 5 pF \[A\], R\_in = 500 MΩ \[A\]. Sympy confirms that the exact numerator zero equals the z formula. The open-loop load is C\_ext + C\_SC = 32 pF.

| Quantity | Closed form | Full 9-node model | ngspice |
| --- | --- | --- | --- |
| A0 | 120.5 dB | 119.7 dB | 121.2 dB |
| p1 | 10.9 rad/s | 9.9 rad/s | — |
| GBW | 1.84 MHz | 1.71 MHz (unity gain) | — |
| p2 | 2.95×10^7 rad/s | 2.95×10^7 rad/s | — |
| p3 | 2.6×10^9 rad/s | 2.7×10^9 rad/s | — |
| z | −1.19×10^8 rad/s | −1.18×10^8 rad/s | — |
| p\_X | 2.6×10^8 rad/s | 2.7×10^8 rad/s | — |

Loop check with T = A(s)·β(s), the same operating point and all parasitics of this section: \[D\]

| Case | C\_L,eff | f\_c closed / 9-node / ngspice | PM closed / 9-node / ngspice |
| --- | --- | --- | --- |
| R\_F 25 kΩ, C\_F 35 pF, C\_PD 10 pF | 46.6 pF | 1.09 / 1.03 / 1.01 MHz | 70.1° / 70.2° / 70.9° |
| R\_F 25 kΩ, C\_F 35 pF, C\_PD 75 pF | 60.6 pF | 376 / 361 / 358 kHz | 61.4° / 61.1° / 61.2° |
| R\_F 1 MΩ, C\_F 5 pF, C\_PD 75 pF | 36.9 pF | 64.3 / 63.4 / 63.1 kHz | 63.8° / 63.5° / 63.5° |
| R\_F 2 MΩ, C\_F 5 pF, C\_PD 75 pF | 36.9 pF | 59.6 / 58.9 / 58.5 kHz | 74.9° / 74.7° / 74.7° |

The loop gain at 20 Hz is 99 dB for all steps. The closed form agrees with ngspice within 0.8° of PM. The scripts are v5m.py and b\_ss.py. \[D\]

## Phase margin & compensation

Scope: DM half circuit, v5 netlist, quiescent point. Hand design point: gm\_in = 96 µS, gm\_out = 0.96 mS, C\_C = 8 pF, R\_Z = 2.08 kΩ, C1 = 0.19 pF \[D\]; f\_pX = 21 MHz, C\_ext = 30 pF, C\_SC = 2 pF \[A\]. C\_ext is 5 pF on the chip and 25 pF at the pad. Scripts: j\_hand.py (hand), v5m.py (9-node), final.py (ngspice).

### 1. Phase budget

The note (“On phase margin”) uses a two-stage op-amp with unity feedback. The loop crosses at GBW. The note writes:

```latex
PM = 90^\circ - \tan^{-1}\frac{GBW}{p_2} - \tan^{-1}\frac{GBW}{z}, \qquad z \ge 10\,GBW
```

The TIA changes two items:

1. The loop crosses at f\_c, not at GBW. The reason is β < 1.
2. The feedback factor β(s) has a zero f\_zβ and a pole f\_pβ. These add phase to the loop.

Loop gain \[D, Small-signal section\]:

```latex
T(s) = A(s)\,\beta(s), \qquad \beta(s) = \frac{1 + sR_FC_F}{(1 + R_F/R_{in}) + sR_F(C_F + C_{in})}
```

```latex
f_{z\beta} = \frac{1}{2\pi R_FC_F}, \qquad f_{p\beta} = \beta_{HF}\,f_{z\beta}, \qquad \beta_{HF} = \frac{C_F}{C_F + C_{in}} \quad [D,\ R_{in} \gg R_F]
```

Phase margin \[D\]:

```latex
PM = \varphi_\beta - \tan^{-1}\frac{f_c}{f_{p2}} + \tan^{-1}\frac{f_c}{f_z} - \tan^{-1}\frac{f_c}{f_{p3}} - \tan^{-1}\frac{f_c}{f_{pX}}
```

```latex
\varphi_\beta = \tan^{-1}\frac{f_{p\beta}}{f_c} + \tan^{-1}\frac{f_c}{f_{z\beta}}
```

- If f\_c ≫ f\_zβ, then φ\_β → 90°. The equation then has the form of the note.
- The zero term has a + sign. R\_Z > 1/gm\_out moves the zero into the left half-plane. The note has the − sign because it has no R\_Z.
- The two folding paths have equal gm and pX ≈ pY. Thus the path zero z\_XY cancels one pole, and one pole f\_pX stays \[D\].
- f\_p3 is the pole that R\_Z makes at the gate node (section 5).

Crossover. Set |GBW/(jf)·β(jf)| = 1 and solve for f \[D\]:

```latex
f_c^2 = \frac{(F^2 - f_{p\beta}^2) + \sqrt{(F^2 - f_{p\beta}^2)^2 + 4F^2f_{z\beta}^2}}{2}, \qquad F = \beta_{HF}\,GBW
```

F is the approximate crossover β\_HF·GBW. F is 10 % low at C\_PD = 75 pF, 1 MΩ/5 pF (59.7 kHz against 66.2 kHz). F is less than 1 % low at C\_PD = 10 pF. Use the exact f\_c in all budgets. \[D\]

### 2. GBW floor (Graeme condition, C\_PD = 75 pF)

Use an ideal integrator A = GBW/(jf). Then PM = φ\_β. Let k = tan(PM\_target). If f\_pβ ≪ f\_c, then f\_c = k·f\_zβ and \[D\]:

```latex
GBW_{min} = \frac{C_F + C_{in}}{2\pi R_FC_F^2}\cdot\frac{k^2}{\sqrt{1 + k^2}}
```

For k = 1 (45°), the equation gives the Graeme condition GBW ≥ (C\_F + C\_in)/(2√2·π·R\_F·C\_F²). \[D\]

C\_in = 2·C\_PD + C\_x = 155 pF \[D; C\_x = 5 pF A\].

| RF / CF | f\_zβ (kHz) | β\_HF | GBW\_min, 45° (MHz) | GBW\_min, 60° (MHz) |
| --- | --- | --- | --- | --- |
| 25 kΩ / 35 pF | 181.9 | 0.184 | 0.70 | 1.48 |
| 100 kΩ / 25 pF | 63.7 | 0.139 | 0.32 | 0.69 |
| 350 kΩ / 15 pF | 30.3 | 0.088 | 0.24 | 0.52 |
| 1 MΩ / 5 pF | 31.8 | 0.031 | 0.72 | 1.53 |
| 2 MΩ / 5 pF | 15.9 | 0.031 | 0.36 | 0.76 |

- The 1 MΩ/5 pF and 25 kΩ/35 pF steps set the floor: 1.53 MHz for 60° \[D\].
- The floor is necessary but not sufficient. f\_p2, f\_p3 and f\_pX use part of the phase budget.

GBW = 1.91 MHz \[D\]. It comes from I\_T = 6 µA, which is a whole number of 1 µA units. The core current 4·I\_T + 2·I\_Q has a flat minimum near 2.25 MHz (hand model, C\_C = 8 pF, I\_Q at the minimum gm\_out) \[D\]:

| GBW (MHz) | 1.5 | 1.75 | 1.91 | 2.25 | 2.5 | 3.0 |
| --- | --- | --- | --- | --- | --- | --- |
| gm\_out min (mS) | 1.13 | 0.90 | 0.83 | 0.76 | 0.80 | 0.98 |
| 4·I\_T + 2·I\_Q (µA) | 132 | 112 | 107 | 105 | 112 | 136 |

- 1.91 MHz uses 2 µA more than the minimum. \[D\]
- Below 1.9 MHz, φ\_β decreases at the large-C\_PD steps. Then gm\_out must increase. \[D\]
- Above 2.5 MHz, f\_c increases at the small-C\_PD steps. Then gm\_out must increase for f\_p2. \[D\]

### 3. Compensation rule (analog of step ①)

Step ① of the note: p2 ≥ 2.2·GBW and z = 10·GBW. These give gm5 = 10·gm1 and C\_C ≥ 0.22·C\_L.

TIA form. Require f\_p2 ≥ k2·f\_c, with f\_c ≈ β\_HF·gm\_in/(2π C\_C) and f\_p2 ≈ gm\_out/(2π C\_L,eff) \[D\]:

```latex
\frac{C_C}{C_{L,eff}} \ge k_2\,\beta_{HF}\,\frac{g_{m,in}}{g_{m,out}} \quad\Longleftrightarrow\quad g_{m,out} \ge 2\pi\,k_2\,f_c\,C_{L,eff}
```

Check: β\_HF = 1, k2 = 2.2, gm\_out = 10·gm\_in give C\_C ≥ 0.22·C\_L. This is the result of the note.

k2 comes from the phase budget \[D\]:

```latex
k_2 = \frac{1}{\tan\left(\varphi_\beta + \tan^{-1}\frac{f_c}{f_z} - \tan^{-1}\frac{f_c}{f_{p3}} - \tan^{-1}\frac{f_c}{f_{pX}} - PM_{target}\right)}
```

Load \[D, Ontology\]: C\_L,eff = C\_F·C\_in/(C\_F + C\_in) + C\_ext + C\_SC, with C\_ext = 30 pF \[A\] and C\_SC = 2 pF \[A\]. In φ1, add C2 = 0.25 pF.

Why f\_p2 ≈ gm\_out/C\_L,eff \[D\]. With R\_Z, the reduced cubic gives p2·p3 = a1/a3 ≈ gm\_out/(R\_Z·C1·C\_L). With p3 = 1/(R\_Z·C1), the result is p2 = gm\_out/C\_L. The classic form gm\_out·C\_C/(C1·C\_C + C1·C\_L + C\_C·C\_L) is correct only for R\_Z = 0.

### 4. Binding step: C\_PD = 75 pF, 25 kΩ / 35 pF

The step with the largest β\_HF (C\_PD = 10 pF) does not set gm\_out. The step with C\_PD = 75 pF sets gm\_out \[D\]:

| Quantity, RF = 25 kΩ, CF = 35 pF | C\_PD = 10 pF | C\_PD = 75 pF |
| --- | --- | --- |
| C\_in | 25 pF | 155 pF |
| β\_HF | 0.583 | 0.184 |
| f\_c | 1.12 MHz | 387 kHz |
| φ\_β | 86.2° | 69.8° |
| C\_L,eff | 46.6 pF | 60.6 pF |
| f\_p2 | 3.28 MHz | 2.52 MHz |
| Allowed p2 lag at PM = 60° | 26.4° | 9.8° |
| k2 | 2.0 | 5.8 |
| gm\_out min | 0.66 mS | 0.85 mS |

Mechanism:

- A large C\_PD puts f\_c near f\_zβ. Thus φ\_β supplies less phase.
- C\_F in series with C\_in is 28.6 pF. This capacitance adds to the 32 pF of C\_ext + C\_SC and lowers f\_p2. \[D\]

The table keeps f\_z and f\_p3 at the design gm\_out. If R\_Z changes with gm\_out (m = 2), the minimum is 0.83 mS. \[D: hand model, all 10 steps\]

Design values:

- gm\_out = 0.96 mS \[D\]. This is 1.15 times the 0.83 mS minimum. The first design used a factor of 1.25.
- The factor 1.15 is sufficient. With ±20 % on gm\_out, GBW and R\_Z, the PM stays above 57°. \[D: 9-node model\]
- I\_Q = gm\_out/(2·(gm/Id)\_out) = 48 µA per output device \[D; (gm/Id)\_out = 10 A\]. This is 8 units of 6 µA.
- The nominal 60° target sets gm\_out. The 50° limit over PVT does not. \[D\]
- The quiescent point is almost the worst case for f\_p2. The Class-AB section gives the simulated values.

### 5. R\_Z

Set R\_Z = m/gm\_out with m = 2 \[A\]. Then \[D\]:

```latex
f_z = -\frac{g_{m,out}}{2\pi(m - 1)C_C} \ \text{(LHP)}, \qquad f_{p3} = \frac{g_{m,out}}{2\pi\,m\,C_1}
```

R\_Z = 2/0.96 mS = 2.08 kΩ \[D\]. f\_z = 19.1 MHz, f\_p3 = 402 MHz \[D\].

Sweep of m at the v5 design point, 25 kΩ/35 pF \[D: hand model\]:

| m | 1.2 | 1.5 | 2.0 | 3.0 |
| --- | --- | --- | --- | --- |
| PM, C\_PD = 75 pF (°) | 60.2 | 60.5 | 61.1 | 62.2 |
| PM, C\_PD = 10 pF (°) | 64.8 | 65.8 | 67.4 | 70.7 |

- A larger m moves f\_z down and adds phase lead. A larger m also moves f\_p3 down by the same factor.
- The PM at the binding step is not sensitive to m, because f\_z is 50 times f\_c. m = 3 adds only 1.1°. Keep m = 2. \[D\]
- C1 is only 0.19 pF, so f\_p3 does not limit m. \[D: HV LUT\]
- R\_Z does not track gm\_out. The PVT cases apply ±20 % to R\_Z and to gm\_out independently. \[A: covers poly-resistor and gm spread\]

### 6. gm\_in and C\_C

Step ③ of the note: gm\_in = 2π·GBW·C\_C \[D\]. I\_T = gm\_in/(gm/Id)\_in with (gm/Id)\_in = 16 \[A\]. The table uses GBW = 1.91 MHz and gm\_out = 1.15 × the minimum, which is the v5 ratio. \[D: hand model\]

| C\_C (pF) | gm\_in (µS) | I\_T (µA) | gm\_out min (mS) | I\_Q (µA) | R\_Z (kΩ) | 4·I\_T + 2·I\_Q (µA) |
| --- | --- | --- | --- | --- | --- | --- |
| 4 | 48 | 3.0 | 0.90 | 51.7 | 1.93 | 115 |
| 6 | 72 | 4.5 | 0.87 | 49.9 | 2.01 | 118 |
| 8 | 96 | 6.0 | 0.83 | 48.0 | 2.08 | 120 |
| 10 | 120 | 7.5 | 0.80 | 46.0 | 2.17 | 122 |
| 12 | 144 | 9.0 | 0.77 | 44.1 | 2.27 | 124 |

C\_C = 8 pF per side \[A\]. CZ1 = CZ2 = 4 pF (equality frozen: the doublet cancels).

The reason for 8 pF is different from the first design. With the 5 pF load, 8–10 pF gave the minimum core current. With the 30 pF load, a smaller C\_C always gives less current. The present reasons are:

- gm\_in = 96 µS gives 3 dB less OTA thermal noise power than C\_C = 4 pF. The cost is 5 µA. \[D\]
- The MIM area is about 4000 µm² per side at 2 fF/µm² \[A\]. 10 pF adds 25 % area and 2 µA.
- C\_C is 42 times C1, so p2 is near gm\_out/C\_L,eff. \[D\]

Results at C\_C = 8 pF: gm\_in = 96 µS, I\_T = 6 µA, I\_Q = 48 µA, R\_Z = 2.08 kΩ \[D\]. The core current is 120 µA, plus bias legs. The limit is 417 µA.

Internal slew rate ≈ I\_T/C\_C = 0.75 V/µs \[D\]. The simulation gives 0.73 V/µs.

### 7. Verification

Design point: GBW = 1.91 MHz, C\_C = 8 pF, gm\_out = 0.96 mS, R\_Z = 2.08 kΩ, 30 pF at each output. “Hand” is the equation of section 1. “ngspice” is the sized v5 netlist at tt, 27 °C, 3.3 V. “Worst PVT” is the 9-node model with ±20 % on GBW, gm\_out and R\_Z, independent, in all eight combinations. All PM values are \[D\].

| C\_PD | RF / CF | f\_c hand / ngspice (kHz) | PM hand (°) | PM ngspice (°) | PM worst PVT (°) |
| --- | --- | --- | --- | --- | --- |
| 75 pF | 25 kΩ / 35 pF | 387 / 358 | 61.1 | 61.2 | 57.1 |
| 75 pF | 100 kΩ / 25 pF | 272 / 255 | 73.3 | 73.5 | 70.4 |
| 75 pF | 350 kΩ / 15 pF | 171 / 162 | 78.0 | 78.0 | 75.5 |
| 75 pF | 1 MΩ / 5 pF | 66.2 / 63.1 | 64.3 | 63.5 | 60.1 |
| 75 pF | 2 MΩ / 5 pF | 61.7 / 58.5 | 75.2 | 74.7 | 72.2 |
| 10 pF | 25 kΩ / 35 pF | 1124 / 1010 | 67.4 | 70.9 | 61.2 |
| 10 pF | 100 kΩ / 25 pF | 957 / 874 | 72.7 | 75.7 | 66.6 |
| 10 pF | 350 kΩ / 15 pF | 717 / 666 | 77.6 | 79.9 | 72.7 |
| 10 pF | 1 MΩ / 5 pF | 320 / 301 | 81.0 | 82.1 | 79.3 |
| 10 pF | 2 MΩ / 5 pF | 319 / 300 | 83.3 | 84.6 | 81.3 |

- All steps meet PM ≥ 60° nominal and PM ≥ 50° at PVT. The minimum is 57.1° at PVT in the model. The ngspice minimum over corners is 58.3° at ss, 85 °C, 3.0 V. \[D\]
- The hand equation agrees with ngspice within 0.8° at C\_PD = 75 pF. It is up to 3.5° low at C\_PD = 10 pF, because f\_pX = 21 MHz is conservative. Use the hand equation for budgets. \[D\]

### 8. Agreement with the Sheet

The Sheet tab “Stability calc” uses the same equations and the same v5 inputs. Its columns “PM, hand”, “ngspice” and “worst PVT” are the same as the table above. If you change an input, the Sheet recalculates only the hand columns.

### 9. Requirements on the devices

| Item | Requirement | v5 result | Tag |
| --- | --- | --- | --- |
| C1 = C\_gs + C\_gd of M17–M20 | ≤ 0.8 pF keeps C\_C ≥ 10·C1 | 0.19 pF | D |
| f\_pX (demodulator R\_on with C\_X, cascode 1/gm7) | ≥ 20 MHz keeps the lag ≤ 3.2° at f\_c = 1.12 MHz | 41 MHz without layout parasitics | D; R\_sw is A |
| C\_ext on OUTP/OUTN | Confirm the pad, board and probe load | 30 pF used | A |

## Class-AB operation

Scope: v5 netlist, tt, 27 °C, 3.3 V, 30 pF at each output, unless a table gives a different condition. Currents, gm and PM come from ngspice with the sized devices. The first version of this section used an EKV model with I\_Q = 27.6 µA. The ngspice results replace that model. Scripts: d\_ab.py, f\_head.py, k\_load.py.

Results:

- I\_Q is 48 µA in the hand model and 52 µA in the simulation. \[D\]
- The peak signal current is 28 µA at 2.8 Vpp and 31 µA at 3.1 Vpp. This is less than I\_Q. The PM requirement with the pad load sets I\_Q, not the signal. \[D\]
- PM increases with the output current. The minimum gm\_out is 1.2 % less than the quiescent value, thus the quiescent point is a good worst case. \[D\]
- The CMFB loop is stable: 32.8 dB, 190 kHz, 85°. \[D\]

### 1. Quiescent current

Two translinear loops set the gate voltages \[D\]:

```latex
V_{SG17} + V_{SG9} = V_{SG37} + V_{SG38}, \qquad V_{GS18} + V_{GS10} = V_{GS40} + V_{GS41}
```

Use the same L in each replica pair. If the current densities in each pair are equal, the V\_GS terms cancel \[D\]:

```latex
\frac{I_Q}{I_B} = \frac{(W/L)_{17}}{(W/L)_{37}} = K_{out}, \qquad \frac{(W/L)_9}{(W/L)_{38}} = \frac{I_C/2}{I_B}
```

This result does not use a device equation. It is correct in all inversion regions.

| Quantity | Value | Tag |
| --- | --- | --- |
| Bias current of the VB5 and VB6 legs, I\_B | 6 µA | A: same unit current as the tails |
| K\_out = M17 : M37 = M18 : M40 | 48 / 6 = 8, or 8 : 1 units | D |
| M9 : M38 = M10 : M41 | 0.5, or 2 : 4 units | D |
| I\_Q, simulated | 52.4 µA | D: ngspice |

The simulated value is 9 % higher. M17 and M18 have V\_DS = 1.65 V, but M37 and M40 have only 1.16 V and 1.00 V. \[D\]

**Mismatch.** Add the errors of the two loops. I\_9 + I\_10 is constant, so the floating-device current terms cancel \[D\]:

```latex
\frac{\Delta I_Q}{I_Q} = -\frac{1}{2}\left(\frac{g_m}{I_D}\right)_{out}\sum_{8}\Delta V_T \quad\Rightarrow\quad \frac{\sigma(I_Q)}{I_Q} = \sqrt{2}\left(\frac{g_m}{I_D}\right)_{out}\sigma_{V_T}
```

The sum has eight devices: M17, M9, M37, M38, M18, M10, M40, M41. The second equation is for an equal σVT in all eight. For the v5 areas, use the root sum of squares \[D: σVT = A\_VT/√(W·L), A\_VT from the PDK model\]:

| Device | A\_VT (mV·µm) | Gate area (µm²) | σVT (mV) |
| --- | --- | --- | --- |
| M17 | 9.0 | 34.6 | 1.5 |
| M37 | 9.0 | 4.3 | 4.3 |
| M9 | 9.9 | 12.1 | 2.8 |
| M38 | 9.9 | 24.2 | 2.0 |
| M18 | 6.6 | 12.5 | 1.9 |
| M40 | 6.6 | 1.6 | 5.3 |
| M10 | 6.7 | 4.3 | 3.2 |
| M41 | 6.7 | 8.6 | 2.3 |
| Root sum of squares |  |  | 9.0 |

σ(I\_Q)/I\_Q = ½ × 10 × 9.0 mV = 4.5 % \[D\]. A Monte Carlo simulation of the full OTA gives 8.4 % (200 runs, minimum I\_Q 39.2 µA). The hand value does not include the bias mirrors M46, M39 and M42.

- M40 and M37 are the two largest terms. A larger area in these two replicas decreases the loop spread first. \[D\]
- The first requirement was σVT ≤ 4 mV for each device. M37 (4.3 mV) and M40 (5.3 mV) do not meet it. \[D\]
- At the Monte Carlo minimum, gm\_out is approximately 770 µS. This is 7 % less than the 0.83 mS minimum for 60°. The PM is then slightly less than 60°, but more than 50°. \[D\]

**Systematic errors** \[D\]:

| Cause | I\_Q (µA) | Change of I\_Q |
| --- | --- | --- |
| I\_C + 0.6 µA (+10 %) | 49.8 | −5.0 % |
| I\_C − 0.6 µA (−10 %) | 55.4 | +5.7 % |
| VDD = 3.0 V | 49.9 | −4.8 % |
| VDD = 3.6 V | 54.7 | +4.4 % |
| −40 °C | 50.8 | −3 % |
| 85 °C | 53.8 | +3 % |

At 85 °C, gm\_out is 871 µS, because gm/Id decreases. This is 10 % less than at 27 °C. Temperature thus has a larger effect on the PM than I\_Q has. \[D: ngspice\]

### 2. I\_P, I\_N and the minimum current

When OUTP supplies current, V\_A decreases and M9 loses current. M10 then takes all of I\_C. V\_GS10 is then at its maximum, and V\_B is at its minimum \[D\]:

```latex
V_{GS18,min} = V_{GS40} + V_{GS41} - V_{GS10}(I_C)
```

M18 thus keeps a minimum current. When OUTP sinks current, the same occurs with M9 and M17.

| Output current (µA) | Output supplies: I\_P / I\_N (µA) | gm17 + gm18 (µS) | Output sinks: I\_P / I\_N (µA) | gm19 + gm20 (µS) |
| --- | --- | --- | --- | --- |
| 0 | 52.4 / 52.4 | 972 | 52.4 / 52.4 | 972 |
| 10 | 58.6 / 48.6 | 986 | 47.1 / 57.1 | 964 |
| 20 | 65.6 / 45.6 | 1003 | 42.7 / 62.7 | 961 |
| 31 | 74.0 / 43.0 | 1024 | 38.9 / 69.9 | 966 |
| 55 | 94.4 / 39.4 | 1076 | 34.0 / 89.0 | 998 |
| 100 | 136.5 / 36.5 | 1170 | 31.2 / 131.2 | 1092 |
| 150 | 185.5 / 35.5 | 1259 | 30.5 / 180.5 | 1191 |

The table values are \[D: ngspice\].

- The minimum current is 35 µA in M18 and 30 µA in M19. These are 0.68·I\_Q and 0.58·I\_Q. The output devices do not cut off. \[D\]
- When the output sinks current, gm\_out first decreases by 1.2 % at 20 µA. The NMOS has a lower gm/Id than the PMOS (8.9 against 9.6 S/A), so it adds less gm than the PMOS loses. \[D\]
- A lower gm/Id in M9–M12 decreases the minimum current. A higher gm/Id increases it. \[D\]

### 3. Peak current

Each output has a peak value of one fourth of the differential peak-to-peak value. The other end of RF is a virtual ground at V\_CM \[D\]:

```latex
I_{pk} = \frac{V_{pp,diff}}{4R_F} = \frac{2.8\ \text{V}}{4 \times 25\ \text{k}\Omega} = 28\ \mu\text{A}
```

- At 3.1 Vpp, I\_pk = 31 µA. At RF = 100 kΩ, I\_pk = 7 µA. \[D\]
- The capacitor current at 1 kHz is less than 0.5 µA. Ignore this current. \[D: 2πf·C\_F·V\_pk\]
- At 31 µA, M17 carries 74 µA and M18 carries 43 µA. \[D: table in section 2\]
- A class-A stage needs I\_Q ≥ 31 µA for this load. The PM already needs 48 µA. Thus class AB does not save current for the PPG signal. Its benefits are the current for slew and a gm\_out that does not collapse at peak current. \[D\]
- The stage can supply 1 mA at ss, 85 °C, 3.0 V. The gate of M17 is then at 0.91 V. \[D: ngspice\]

### 4. Swing at peak current

Worst case: VDD = 3.0 V, 3.1 Vpp differential, so ± 0.775 V at each output. Supply and swing are \[K, Table 5\]. V\_CM = VDD/2 = 1.50 V (accepted by James). The simulation applies 31 µA at each input with RF = 25 kΩ \[D: ngspice\]:

| Corner, VDD = 3.0 V | M17: I\_D, V\_SD / V\_SDsat | M20: I\_D, V\_DS / V\_DSsat | Smallest margin |
| --- | --- | --- | --- |
| tt, 27 °C | 71.8 µA, 0.73 / 0.22 V | 68.8 µA, 0.72 / 0.19 V | 0.51 V |
| tt, 85 °C | 73.3 µA, 0.73 / 0.25 V | 70.1 µA, 0.72 / 0.22 V | 0.48 V |
| ss, 85 °C | 72.2 µA, 0.73 / 0.25 V | 68.8 µA, 0.72 / 0.23 V | 0.48 V |
| ss, −40 °C | 68.9 µA, 0.73 / 0.18 V | 65.5 µA, 0.72 / 0.15 V | 0.55 V |

- M17 and M20 stay in saturation at full swing. The smallest margin is 0.48 V. \[D\]
- The chopper ripple uses up to 0.15 V differential, or 0.075 V at each output. The margin includes this value easily. \[D\]
- V\_SG of M17 increases by 38 mV from I\_Q to 31 µA of output current. H5 must include this value. \[D\]

### 5. Slew rate

**Internal limit.** With the inputs fully steered, the upper branch supplies 0.5·I\_T and the lower branch takes 1.5·I\_T. The difference I\_T charges C\_C \[D\]:

```latex
SR_{int} = \frac{I_T}{C_C} = \frac{6\ \mu\text{A}}{8\ \text{pF}} = 0.75\ \text{V}/\mu\text{s per side}
```

The differential value is 1.5 V/µs. \[D: 2 × SR\_int\] The simulation gives 0.73 V/µs per side. \[D: ngspice\]

**External limit.** The output stage must supply the load, C\_C and RF at this slew rate \[D\]:

```latex
I_{out} = SR_{int}\,C_{L,eff} + I_T + I_{pk}
```

I\_out = 45 + 6 + 31 = 82 µA with C\_L,eff = 60.6 pF, which includes 25 pF at the pad. The output stage can supply 1 mA at the slowest corner. Thus the internal limit controls the slew rate. \[D\]

**Requirement: \[D: SR = 2πf·V\_pk for a sine, and I\_pk/C\_F for a pulse\]**

| Signal | Required SR per side | Result with 0.75 V/µs |
| --- | --- | --- |
| Sine, 20 Hz, 2.8 Vpp | 0.09 mV/µs | Pass |
| Sine, 1 kHz, 2.8 Vpp | 4.4 mV/µs | Pass, factor 170 |
| Full-scale current pulse, 25 kΩ / 35 pF | I\_pk/C\_F = 0.80 V/µs | The output slews for a short time |
| Full-scale current pulse, all other steps | ≤ 0.28 V/µs | Pass |

The proposal specifies sine signals of 0.5–20 Hz and gives no LED pulse width (Table 5; section 6). SR is thus not a sizing driver. If you use a pulsed LED at 25 kΩ, set I\_T ≥ 6.4 µA to prevent slew. v5 has 6 µA, which is 6 % less. The signal limits are \[K\]. The 6.4 µA limit is \[D: 0.80 V/µs × 8 pF\].

### 6. gm\_out, R\_Z and PM at peak current

R\_Z is constant. gm\_out changes with the output current \[D\]:

- f\_p2 = gm\_out/(2π·C\_L,eff) increases when gm\_out increases. This adds phase margin.
- R\_Z·gm\_out increases from 2.02 to 2.13 at 31 µA (output supplies current). The LHP zero moves from 19 MHz to 18 MHz. This has almost no effect, because f\_c is less than 1.1 MHz. \[D\]
- f\_p3 = 1/(2π·R\_Z·C1) = 402 MHz does not change.

Differential PM with one output that supplies current and one output that sinks it \[D: ngspice, tt\]:

| Output current | 25 kΩ, C\_PD 75 pF | 25 kΩ, C\_PD 10 pF | 1 MΩ, C\_PD 75 pF |
| --- | --- | --- | --- |
| 0 | 61.2° | 70.9° | 63.5° |
| 31 µA | 61.8° | 72.1° | 63.6° |
| 55 µA | 62.8° | 73.9° | 63.7° |
| 100 µA | 64.3° | 76.7° | 63.9° |

- The PM does not go below its quiescent value in this table. The sum of the two sides controls the differential loop. This sum always increases. \[D\]
- The DC loop gain increases from 121 dB to 125 dB at 100 µA. The loop gain at 20 Hz stays at 99 dB. \[D\]

### 7. CMFB loop

Signal path in v5. Follow a common-mode increase of the outputs:

- C1a and C1b move VCMFB up. M43 takes more current.
- M44 is a diode. Its gate moves down, so M21 and M22 supply more current into X1 and X2.
- A and B move up. M17 supplies less current and M18 takes more current. The outputs move down.

The loop has three inversions, so the feedback is negative. \[D\]

History: in v3, NMOS devices M21 and M22 took current from Y1 and Y2. That loop had two inversions, thus positive feedback. Do not simulate v3.

A second common-mode loop goes through RF and the finite tail resistance. This loop is positive. With the CMFB off, its DC gain is 3700 (71 dB), and its unity-gain frequency is 4.4 kHz \[D: ngspice\]. The CMFB must be stronger than this loop \[D\]:

```latex
\beta_{CM}\,G_{m,CMFB} > G_{tail} = \frac{1}{2R_{tail,P}} + \frac{1}{2R_{tail,N}}
```

For v5, the output conductances of M27 (0.20 µS) and M28 (0.33 µS) give G\_tail = 0.27 µS. β\_CM·G\_m,CMFB is 9.7 µS. The condition is satisfied by a factor of 36. \[D\]

This factor is also the DC gain of the CMFB loop: 36 = 31 dB by hand and 32.8 dB in the simulation. The positive loop thus limits the CMFB gain. Longer tails M27 and M28 increase it. \[D\]

Currents in v5: I\_S = 4 µA, I\_J = 5 µA and I\_K = 9 µA. The CMFB branch controls 56 % of the upper current. This share prevents a latch at a rail (Budget section).

Loop gain and crossover of v5 \[D\]:

```latex
f_{c,CM} \approx \frac{\beta_{CM}\,G_{m,CMFB}}{2\pi C_C}, \qquad G_{m,CMFB} = \frac{g_{m43}}{1 + g_{m43}R_{18}}\cdot\frac{I_{21}}{I_{44}}, \qquad \beta_{CM} = \frac{2C_{1a}}{2C_{1a} + C_{g43}}
```

The CM loop has the same two stages and the same C\_C as the DM loop. Its input transconductance is 10 times smaller. Thus f\_c,CM is far below f\_p2. \[D\]

| Quantity | Hand | ngspice |
| --- | --- | --- |
| gm43, with body effect | 15.5 + 5.5 = 21.0 µS | — |
| Degeneration of M43, 1 + (gm43 + gmb43)·R18 | 3.9 | — |
| I\_21/I\_44 | 2.5 | 2.48 |
| G\_m,CMFB | 9.8 µS | — |
| β\_CM | 0.99 | — |
| Loop gain at DC | 31 dB | 32.8 dB |
| f\_c,CM | 193 kHz | 190 kHz |
| PM | — | 85° |

- The PM is 85° for all ten R\_F and C\_F steps. \[D: ngspice\]
- The mirror pole is f\_T/6 = 8 MHz, because M44 drives M21 and M22 (ratio 2 + 5 + 5). It uses 1.4° of phase. \[D\]
- The CM time constant is 0.84 µs. This is 4 % of the chopper half-period at 25 kHz. \[D: 1/(2π·f\_c,CM)\]
- The outputs return to mid-supply from 0 V and from VDD in all start-up runs (Budget and Switched simulation sections). \[D\]
- C2 sets the DC value of VCMFB one time in each clock period. The continuous path through C1 sets the PM.

### 8. Output load

The proposal connects VOUTP and VOUTN directly to pads (Table 4). The test plan uses the QFN-64 board and an oscilloscope (Table 6). There is no output buffer. The on-chip part is 5 pF. The pad, package, board and 10× probe add approximately 25 pF \[A\]. The v5 design includes both parts, thus C\_ext = 30 pF.

| Load added to the 5 pF on-chip part | Minimum PM, tt, 27 °C, 3.3 V | Minimum PM, ss, 85 °C, 3.0 V | gm\_out min for 60° (hand) |
| --- | --- | --- | --- |
| 0 | 64.1° | 61.3° | 0.44 mS |
| 10 pF | 63.1° | 60.3° | 0.60 mS |
| 25 pF, design value | 61.2° | 58.3° | 0.83 mS |
| 40 pF | 59.2° | 56.2° | 1.07 mS |

The PM values are the lower of the two steps 25 kΩ/35 pF and 1 MΩ/5 pF at C\_PD = 75 pF \[D: ngspice\]. The hand values are \[D\].

- v5 includes the pad load in gm\_out. A series resistor at the pads is not necessary.
- Each 10 pF of added load decreases the PM by 1.3° near the design point. \[D\]
- 40 pF meets the 50° minimum, but not the 60° typical value. A 1× probe (approximately 100 pF \[A\]) is not in this range. Use a 10× or an active probe.

### 9. Comparison with Hogervorst 1994

Page numbers are the journal pages. “Fig. 2” is the proposal figure. Values from the paper are \[K\].

| Item | Hogervorst 1994 | v5 | Result |
| --- | --- | --- | --- |
| Output stage | Common-source M25, M26 with floating M19, M20 (p. 1507, Fig. 5) | M17–M20 with M9–M12 | Same |
| I\_Q control | Two translinear loops with stacked diodes M21–M24 (p. 1507) | VB5 and VB6 from the replicas M37–M42 | Same principle |
| Output-to-diode ratio | 120/2 : 30/2 and 40/2 : 10/2, thus 4 : 1 (p. 1510, Fig. 13) | 8 : 1 | Different value |
| Minimum current | One floating device takes all the bias current; the W/L ratios set the minimum (p. 1507) | Same mechanism, 0.58·I\_Q to 0.68·I\_Q | Same |
| Position of the class-AB control | In the summing circuit, biased by the cascodes, for low noise and offset (p. 1508, Fig. 8) | Between M7/M8 and M13/M14 | Same |
| I\_Q against input CM | I\_Q changes when the tail currents change (p. 1508) | The virtual ground holds the input CM. If M27 leaves saturation, I\_Q falls to 37 µA | No effect in the permitted V\_CM range |
| I\_Q against supply | Floating current source M27, M28 cancels the change (p. 1509, Fig. 11) | No floating source; I\_C is the difference of two current sources | Different: ± 5 % for ± 0.3 V, and I\_C errors go to I\_Q |
| gm control of the input pairs | Three-times current mirrors (p. 1506, Fig. 4) | None | Different; not necessary at a constant V\_CM |
| Signal path | Single-ended output, with current mirrors M11–M18 (p. 1509) | Fully differential, thus a CMFB loop is necessary | Different |
| Compensation | Miller capacitors with no R\_Z (pp. 1509–1510, Fig. 13, eq. 4) | Split Miller with R\_Z = 2.08 kΩ | Different: R\_Z gives an LHP zero |
| Alternative compensation | Miller loop through the cascodes; output pole × C\_M/C\_GS (p. 1510, Fig. 14, eq. 5) | Not used | Option if the pad load is more than 40 pF |
| Slew rate | The tail current and the compensation capacitor set the slew rate (p. 1511) | I\_T/C\_C = 0.75 V/µs | Same |

### 10. Requirements on the devices

| Item | Requirement | v5 result |
| --- | --- | --- |
| σVT of M9–M12, M17–M20, M37, M38, M40, M41 | ≤ 4 mV | M37 4.3 mV and M40 5.3 mV: not met. Others: 1.5 to 3.2 mV \[D\] |
| V\_SDsat of M17 at peak current, 85 °C | ≤ 0.63 V (V\_SD minus 0.1 V) | 0.25 V \[D\] |
| gm/gds of M9 and M10 | ≥ 60 for ± 5 % supply change of I\_Q | 164 and 209 \[D\] |
| Output resistance of M27 and M28 | G\_tail ≤ 0.1·β\_CM·G\_m,CMFB | 0.028 \[D\] |
| Mirror pole of M44 | ≥ 10 MHz | 8 MHz. The PM is 85°, thus this is accepted \[D\] |

## Noise, offset and ripple

Scope: v5 netlist, tt, 27 °C, 3.3 V, f\_chop = 25 kHz, C\_PD = 75 pF. f\_chop and C\_PD are \[K, Table 5\]. The hand values use gm\_in = 96 µS and the v5 gate areas. The ngspice values use the sized netlist. Scripts: j\_hand.py, e\_noise.py, h\_off.py, i\_rip.py.

Results:

- The TIA with photodiode shot noise meets 30 pArms: 14.4 pA at 31 µA and 24.4 pA at 93 µA. \[D\]
- The IDAC does not meet 30 pArms. Its reference mirror adds 730 pA at 31 µA and 2186 pA at 93 µA. \[D\] The OTA version does not change this result.
- The OTA adds 2.8 pA at RF = 25 kΩ. Shot noise is five times larger. \[D\]
- M3 and M4 give 56 % of the chopped OTA noise power. \[D\]
- At VDD = 3.0 V, V\_CM must not be more than 1.55 V. Use V\_CM = VDD/2. \[D\]

### 1. OTA input-referred noise

Differential noise with two equal sides \[D\]:

```latex
\overline{e_n^2} = \frac{2}{g_{m,in}^2}\sum_x S_{i,x}, \qquad S_{i,x} = 4kT\left[\frac{\gamma g_{mx}}{(1+g_{mx}R_x)^2} + \frac{1}{R_x}\left(\frac{g_{mx}R_x}{1+g_{mx}R_x}\right)^2\right] + \frac{K_x}{(WL)_x f}\left(\frac{g_{mx}}{1+g_{mx}R_x}\right)^2
```

Device data \[K, PDK model\]:

| Device, gm/Id | Used for | K (V²·µm²) | γ | A\_VT (mV·µm) |
| --- | --- | --- | --- | --- |
| NMOS, L = 4 µm, 16 | M3, M4 | 3.2 × 10⁻¹⁰ | 1.35 | 6.3 |
| PMOS, L = 2 µm, 16 | M1, M2 | 3.9 × 10⁻¹¹ | 0.46 | 8.0 |
| NMOS, L = 4 µm, 8 | M15, M16 | 4.2 × 10⁻¹⁰ | 1.52 | 6.2 |
| PMOS, L = 4 µm, 8 | M5, M6, M21, M22 | 5.5 × 10⁻¹¹ | 0.61 | 8.6 |

The 1/f power of the NMOS is approximately 8 times that of the PMOS for the same area.

Chopped devices. These devices are before the demodulators. The gate areas are the v5 sizes. gm·R is 2.2 for M5 and M15, and 0.9 for M21, because R7 is smaller to prevent the latch. The table values are \[D\]. The last column is the share of the chopped noise from ngspice, with 1/f noise and with the resistor.

| Device (each side) | Gate area (µm²) | gm/gm\_in | Thermal, differential (nV/√Hz) | Share of thermal power | 1/f at 1 Hz, hand / ngspice (µV/√Hz) | Share of chopped power, ngspice |
| --- | --- | --- | --- | --- | --- | --- |
| M4, NMOS input | 80 | 0.50 | 15.2 | 47 % | 1.41 / 1.41 | 56 % |
| M2, PMOS input | 110 | 0.50 | 8.9 | 16 % | 0.42 / 0.44 | 13 % |
| M15 + R5 | 52 | 0.75 | 9.6 | 19 % | 0.93 / 0.64 | 17 % |
| M5 + R3 | 62 | 0.33 | 5.6 | 6 % | 0.14 / 0.11 | 5 % |
| M21 + R7 | 77 | 0.42 | 7.8 | 12 % | 0.26 / 0.23 | 9 % |
| Total |  |  | 22.2 | 100 % | 1.8 / 1.63 | 100 % |

- The hand value of the 1/f noise of M15 is high, because the hand equation does not include gmb in the degeneration.
- Without the source resistors, the chopped noise is 40.4 nV/√Hz. With them, it is 28.3 nV/√Hz. Degeneration decreases the noise by 3.1 dB. \[D: ngspice\]
- The tails (M27, M28) and M43, M44 add only common-mode noise.
- The 1/f corner is 6.4 kHz by hand and 4.4 kHz in ngspice. The baseband noise of a chopped stage is \[D, Enz and Temes approximation\]:

```latex
e_{n,ch}^2 \approx e_{n,w}^2\left(1 + 0.85\,\frac{f_k}{f_{chop}}\right)
```

This gives 24.5 nV/√Hz by hand. ngspice gives 28.3 nV/√Hz with the sum over the odd chopper harmonics, or 125 nVrms in 0.5–20 Hz. The two values differ by 15 %. Use 28.3 nV/√Hz. Without the chopper, the value is 3.1 µVrms. Do not use f\_chop = 10 kHz: the noise is 33.8 nV/√Hz, thus 43 % more power than at 25 kHz. \[D: ngspice\]

Unchopped devices. These devices are after the demodulators. The weights and the noise come from ngspice \[D\].

| Device | Gate area (µm²) | Weight, V\_id / V\_gate | Noise, 0.5–20 Hz |
| --- | --- | --- | --- |
| M13, M14 | 25 | 0.0062 | 62 nVrms |
| M7, M8 | 91 | 0.0020 | 4 nVrms |
| M17–M20 | 35 (P), 12 (N) | — | 1 nVrms |
| M9–M12 | 12 (P), 4 (N) | — | 1 nVrms |
| Total |  |  | 63 nVrms |

M13 is the largest residual 1/f source, because R\_Y is low and its area is small. If R\_Y or the area of M13 increases, this noise decreases. The total is 1.25 pA at 25 kΩ, which is not critical. \[D\]

### 2. TIA input-referred current noise

The input current i flows from IINP to IINN. Thus V\_out,diff = 2·R\_F·i. A noise current at only one input node has a weight of 1/2 \[D\].

| Source | Equation (PSD or rms) |
| --- | --- |
| Photodiode shot | 2q·I\_PD |
| IDAC banks | (S\_source + S\_sink)/4, not chopped |
| IDAC reference | I\_cancel · δI\_ref/I\_ref, not chopped |
| R\_F, two resistors | 4kT/(2R\_F) |
| OTA voltage noise | e\_n/(2R\_F) |
| OTA voltage noise through C | e\_n·ω·(C\_PD + C\_x/2 + C\_F/2) |

The IDAC connects to IINP and IINN before the input chopper. Chopping thus does not remove the IDAC 1/f noise.

A reference error changes the source current and the sink current together. In the differential path, the two errors add. The noise of one 1× diode is thus multiplied by the code (31).

**Budget, RF = 25 kΩ, 0.5–20 Hz, pArms.** IDAC: unit cell 100 µm², L = 8 µm, gm/Id = 5 \[A\]; code 31; I\_unit = 1 µA and 3 µA. The table values are \[D\].

| Source | 31 µA | 93 µA | Power share at 93 µA against 30 pA |
| --- | --- | --- | --- |
| Photodiode shot | 13.9 | 24.1 | 65 % |
| R\_F thermal | 2.5 | 2.5 | 0.7 % |
| OTA e\_n/(2R\_F), chopped | 2.5 | 2.5 | 0.7 % |
| OTA, unchopped devices | 1.3 | 1.3 | 0.2 % |
| e\_n·ωC | 0.001 | 0.001 | 0 |
| TIA + shot | 14.4 | 24.4 | 66 %: pass |
| IDAC banks | 62 | 187 | 39 times the limit |
| IDAC reference mirror | 730 | 2186 | 5300 times the limit |
| Total | 733 | 2194 | Fail |

![Chart: The IDAC reference mirror breaks the 30 pA limit; the TIA does not (OTA rows: ngspice, v5 netlist (tt, 27 °C). Shot, R\_F and IDAC rows: equations in this section with SKY130 PDK data. The e\_n·ωC term (0.001 pA) is not shown.)](images/chart-7291c71bf6e65d64.png)

*The text below describes the image above and may be incomplete or inexact.*

+ Input-referred current noise, pArms, 0.5–20 Hz, R\_F = 25 kΩ, log scale
+ 1 · 10 · 100 · 1,000
+ Limit 30 pA
+ IDAC reference mirror · 2,185.5
+ IDAC reference mirror, 31 µA: 729.9 pA (31 µA cancelled)
+ IDAC reference mirror, 93 µA: 2185.5 pA (93 µA cancelled)
+ IDAC banks, 31 µA: 62.3 pA (31 µA cancelled)
+ IDAC banks, 93 µA: 186.6 pA (93 µA cancelled)
+ Photodiode shot, 31 µA: 13.9 pA (31 µA cancelled)
+ Photodiode shot, 93 µA: 24.1 pA (93 µA cancelled)
+ R\_F thermal, 31 µA: 2.54 pA (31 µA cancelled)
+ R\_F thermal, 93 µA: 2.54 pA (93 µA cancelled)
+ OTA e\_n, chopped, 31 µA: 2.49 pA (31 µA cancelled)
+ OTA e\_n, chopped, 93 µA: 2.49 pA (93 µA cancelled)
+ OTA, unchopped devices, 31 µA: 1.25 pA (31 µA cancelled)
+ OTA, unchopped devices, 93 µA: 1.25 pA (93 µA cancelled)

With no cancellation current (dark), the total is 3.8 pA at 25 kΩ and 0.3 pA at 2 MΩ. \[D\]

**Limit for the IDAC** \[D\]:

| Item | 31 µA | 93 µA |
| --- | --- | --- |
| Noise available for the IDAC | 26.3 pA | 17.4 pA |
| Necessary relative noise, 0.5–20 Hz | 0.85 ppm | 0.19 ppm |
| Relative noise of the mirror above | 24 ppm | 24 ppm |
| Reference mirror with no 1/f noise | 55 pA | 95 pA |

- A larger area cannot correct this. The thermal noise of a 1 µA or 3 µA reference alone is more than the limit. \[D\]
- The SoC source of IBIAS\_IDAC and the LED driver must meet the same relative noise. The proposal gives no value for them \[L\].
- The test plan measures IRN with a darkened photodiode (Table 6). With no cancellation, the design passes. Recommendation: specify IRN = 30 pArms at I\_cancel = 0, and specify a relative noise for the IDAC.
- For a PPG signal of 1 % of 31 µA, the SNR with 733 pA is 43 dB. \[D\]

### 3. Offset

**Raw offset, chopped** \[D from A\_VT and the areas above\]:

| Device pair | Gate area of one device (µm²) | Weight to the input | 1σ at the input (mV) |
| --- | --- | --- | --- |
| M1, M2, PMOS input | 110 | 0.52 | 0.56 |
| M3, M4, NMOS input | 80 | 0.48 | 0.48 |
| M21, M22 | 77 | 0.20 | 0.27 |
| M15, M16 | 52 | 0.19 | 0.22 |
| M5, M6 | 62 | 0.09 | 0.14 |
| Total, hand |  |  | 0.83 |
| Monte Carlo, transistors only |  |  | 1.23 |
| Monte Carlo, with 0.35 µm resistors |  |  | 1.38 (3σ = 4.1 mV) |

The weights are \[D: ngspice\]. The hand total uses A\_VT/√(W·L) and is 1.5 times less than the Monte Carlo result. Use the Monte Carlo value. \[D: 200 runs, each transistor unit has its own random value\]

**Residual offset after the chopper:**

| Cause | Value | Tag |
| --- | --- | --- |
| V\_T mismatch of M7, M8 (weight 0.0020) and M13, M14 (weight 0.0062) | 12.6 µV (1σ), 38 µV (3σ) | D |
| Duty-cycle error of 0.1 % × 2 × 4.1 mV | 8.3 µV | A |
| Clock coupling, 82 pA at the inputs (switched simulation) | 4.5 µV at 25 kΩ, 165 µV at 1 MΩ, 344 µV at 2 MΩ | D; the coupling C is A |

At 25 kΩ, the residual offset meets the 100 µV typical value. The unchopped cascodes M13 and M14 set its spread. At 1 MΩ and 2 MΩ, clock coupling sets the offset. It is then more than 100 µV, but less than the 1000 µV maximum. \[D\]

### 4. Chopper ripple

The loop holds the OTA-side input at the offset. The input chopper thus puts a square wave of ± V\_os across the photodiode. The output ripple is \[D\]:

```latex
V_{ripple} = V_{os}\,\left|\frac{A}{1+A\beta}\right|_{f_{chop}} \approx V_{os}\,\left|\frac{1+sR_F(C_F+C_{in})}{1+sR_FC_F}\right|
```

The table uses f\_chop = 25 kHz and C\_PD = 75 pF. The model column uses the 9-node model with the v5 gain and all odd harmonics. The switched column uses real switches and clocks. Both use a raw offset of 3.6 mV. \[D\]

| RF / CF | f\_−3dB (kHz) | Noise gain at f\_chop | Peak gain (V/V) | Ripple peak, model (mV) | Ripple peak, switched ngspice (mV) |
| --- | --- | --- | --- | --- | --- |
| 25 kΩ / 35 pF | 182 | 1.2 | 3.1 | 19 | 24 |
| 100 kΩ / 25 pF | 64 | 2.7 | 5.1 | 33 | — |
| 350 kΩ / 15 pF | 30 | 6.8 | 8.6 | 56 | — |
| 1 MΩ / 5 pF | 32 | 16.2 | 17.8 | 119 | 149 |
| 2 MΩ / 5 pF | 16 | 21.8 | 22.0 | 130 | 151 |

- The model is 14 to 21 % low against the switched simulation. Use the switched values.
- The ripple is proportional to the raw offset. With the 3σ offset of 4.1 mV, the largest ripple is 172 mV. \[D\]
- The proposal says that R\_F and C\_F filter the ripple. This is correct for a noise current. It is not correct for the OTA offset, because C\_PD increases the noise gain.
- 172 mV is 12 % of the 1.4 V peak swing. Keep this margin in the swing budget. \[D\]
- The ripple is at 25 kHz and above. A digital filter after the ADC removes the ripple from the 0.5–20 Hz band. \[D\]
- A lower raw offset decreases the ripple in proportion. The input-pair area sets most of the offset.

### 5. Headroom of the v5 netlist

VDD = 3.0 V, −40 °C, V\_CM = VDD/2 = 1.50 V. The table gives V\_DS minus V\_DSsat for the critical devices \[D: ngspice\]:

| Device | tt | ss | ff | sf | fs |
| --- | --- | --- | --- | --- | --- |
| M27, PMOS tail (H1) | 160 mV | 116 mV | 206 mV | 68 mV | 251 mV |
| M28, NMOS tail (H2) | 237 mV | 218 mV | 255 mV | 279 mV | 196 mV |
| M5 (H3) | 84 mV | 86 mV | 77 mV | 82 mV | 87 mV |
| M15 (H4) | 110 mV | 122 mV | 100 mV | 108 mV | 113 mV |
| M21 (H4) | 257 mV | 257 mV | 250 mV | 252 mV | 261 mV |
| M13 (H4) | 368 mV | 395 mV | 339 mV | 276 mV | 459 mV |

All devices are in saturation. M27 at sf has the smallest margin, 68 mV. At 85 °C, sf, M13 has only 35 mV (Budget section).

V\_CM limit. If V\_CM increases, M27 loses headroom. When M27 leaves saturation, the PMOS pair loses its current. The CMFB cannot correct this. The output common mode then jumps to 1.85–2.03 V, and I\_Q falls to 37 µA \[D: ngspice, −40 °C\]:

| VDD | Largest V\_CM, ss | Largest V\_CM, sf | VDD/2 |
| --- | --- | --- | --- |
| 3.0 V | 1.60 V | 1.55 V | 1.50 V |
| 3.1 V | 1.70 V | 1.65 V | 1.55 V |
| 3.2 V | 1.75 V | 1.75 V | 1.60 V |
| 3.3 V | 1.75 V | 1.75 V | 1.65 V |

The test used steps of 50 mV up to 1.75 V.

- The Table 5 range of 1.55–1.75 V is not possible at VDD = 3.0 V. A constant V\_CM of 1.65 V fails at 3.0 V, ss and sf, −40 °C. \[D\]
- V\_CM = VDD/2 is correct at all supplies. The smallest margin is then 50 mV of V\_CM at sf, 3.0 V. James accepted V\_CM = VDD/2. \[D\]
- The low limit is V\_CM ≥ 1.30 V at 3.0 V, from M28 at fs, −40 °C. \[D\]
- The tail noise is common-mode. Source resistors at M27 and M28 give no noise benefit and use headroom. v5 does not have R1 and R2.
- G\_tail is 0.27 µS and the CMFB term is 9.7 µS. The CM loop condition of Class-AB section 7 is satisfied. \[D\]

### 6. gm/Id assignments

These are the v5 targets. The column “Simulated” gives gm/Id from ngspice at tt, 27 °C \[D\]. The target values are \[A\].

| Role | gm/Id target (S/A) | Simulated | L (µm) | gm·R | Noise or mismatch reason |
| --- | --- | --- | --- | --- | --- |
| M1, M2 (PMOS input) | 16 | 16.0 | 2 | — | High gm per µA. More area decreases the offset and the ripple |
| M3, M4 (NMOS input) | 15.5 | 15.0 | 4 | — | The maximum is approximately 18.5. L = 4 µm gives the area for low 1/f noise and offset. M3 and M4 give 56 % of the chopped noise |
| M5, M6 (upper sources) | 8 | 7.9 | 4 | 2.2 | Low gm/gm\_in decreases thermal noise and offset weight |
| M15, M16 (lower sinks) | 8 | 7.5 | 4 | 2.2 | Second noise source (17 %). NMOS 1/f noise is high, but chopped |
| M21, M22 (CMFB sources) | 8 | 8.1 | 4 | 0.9 | 9 % of the noise. The latch condition limits R7 and R8 |
| M43 / M44 (CMFB inverter) | 8 | 7.9 / 8.1 | 4 | 2.2 / 0.9 | Common-mode noise only. Speed and CM gain set these values |
| M27, M28 (tails) | 8 | 7.9 / 7.7 | 4 | 0 | Common-mode noise only. Headroom sets this value |
| M7, M8 (cascodes) | 14 | 13.4 | 2 | — | Not chopped. Weight 0.0020 |
| M13, M14 (cascodes) | 14 | 12.8 | 2 | — | Not chopped. Weight 0.0062. Largest residual 1/f noise |
| M9–M12 (Monticelli) | 15 | 15.1 / 15.5 | 1 | — | Noise weight is almost zero. The area sets part of σ(I\_Q) |
| M17–M20 (output) | 10 | 9.6 / 8.9 | 0.8 | — | Noise weight is very small. σ(I\_Q) and f\_T set this value |
| M37, M38, M40, M41 (replicas) | Same as the device that each one copies | 9.9 / 15.0 / 9.0 / 15.3 | Same L | — | Equal density. σVT adds to σ(I\_Q) with the same weight |
| IDAC mirrors | ≤ 5 | — | ≥ 8 | — | Not part of the OTA. Relative noise is proportional to gm/Id. A PMOS reference has 6 times less 1/f power, but still fails |

## Budget & gain split

The OTA uses 149 µA at 3.3 V. At 3.6 V, the worst corner uses 160 µA, or 0.58 mW. The limit is 1.5 mW. The Phase margin, Class-AB and Noise sections use the same v5 values. Currents and power are \[D\]. The limit is \[K, Table 5\].

The column “Simulated” gives ngspice results for the sized netlist: tt, 27 °C, 3.3 V, 25 pF at each output pad, unless a cell gives a different condition. These AC and DC simulations use an averaged SC-CMFB and 3 kΩ demodulator resistors. The Switched simulation section uses real switches and clocks.

### Summary

| Quantity | Hand value | Simulated |
| --- | --- | --- |
| GBW | 1.91 MHz \[D\] | Crossover 358 kHz at the binding step |
| PM, 25 kΩ / 35 pF, C\_PD 75 pF | 61.1° \[D\] | 61.2° |
| PM, worst PVT | 57.1° \[D\], with ±20 % on GBW, gm\_out and R\_Z | 58.3° at ss, 85 °C, 3.0 V; R\_Z and C\_C constant |
| A\_OL | 117.0 dB \[D\] | 121.2 dB; minimum 102.5 dB at sf, 85 °C, 3.0 V |
| Slew rate, each side | 0.75 V/µs \[D\] | 0.73 V/µs |
| I\_Q, each output device | 48 µA \[D\] | 52 µA; 46 to 57 µA over corners |
| σ(I\_Q), mismatch | 4.5 % \[D\] | 8.4 %, with 0.35 µm resistors |
| Raw offset, 1σ | 0.83 mV \[D\] | 1.38 mV, with 0.35 µm resistors |
| Chopped noise, f\_chop = 25 kHz | 24.5 nV/√Hz \[D\] | 28.3 nV/√Hz |

### ② Input transconductance

```latex
g_{m,in} = g_{m2} + g_{m4} = (g_m/I_D)_{in}\, I_T = 16 \times 6\ \mu A = 96\ \mu S
```

```latex
GBW = \frac{g_{m,in}}{2\pi C_C} = \frac{96\ \mu S}{2\pi \times 8\ pF} = 1.91\ MHz
```

- C\_C = 8 pF for each side \[A: 3 dB less noise power than 4 pF for 5 µA; James accepted\].
- (gm/ID)\_in = 16 S/A \[A: the NMOS maximum is approximately 18.5 S/A\].

### ③ Slew rate and tail currents

```latex
SR = \frac{I_T}{C_C} = \frac{6\ \mu A}{8\ pF} = 0.75\ V/\mu s
```

The 1 kHz, 2.8 Vpp signal needs 4.4 mV/µs \[D\]. Thus GBW sets the tail current, not SR. If the LED is pulsed at 25 kΩ, the current pulse needs 0.80 V/µs. The output then slews for a short time.

### ④ Gain error to A\_OL

```latex
\varepsilon = \frac{1}{A_{OL}\,\beta(0)},\qquad \beta(0) \approx 1
```

| A\_OL | Gain error | Tag |
| --- | --- | --- |
| 75 dB, minimum in Table 5 | 0.018 % | D |
| 90 dB, typical in Table 5 | 0.0032 % | D |
| 102.5 dB, worst corner | 0.0007 % | D |

### ⑤ Split of A1 and A2

Your rule is A1 (dB) = 2 × A2 (dB). The target was A1 = 78 dB and A2 = 39 dB. The simulated design has 82 dB and 39 dB \[D\].

```latex
A_2 = \frac{g_{m17}+g_{m18}}{g_{ds17}+g_{ds18}+\dfrac{1}{R_F+R_{in}}} = \frac{969\ \mu S}{10.4\ \mu S} = 93 = 39.4\ dB
```

The remote end of R\_F is the virtual ground, and R\_in ≥ 100 MΩ \[A\]. Thus R\_F = 25 kΩ does not decrease A2 at DC. If R\_F connected the output to an AC ground, A2 would be 19 V/V.

A1 is the remaining gain: 121.2 − 39.4 = 81.8 dB \[D\].

### Common-mode latch and the new current split

The first transistor-level simulation found a fault in the 7 / 2 split. The outputs can stay at 0 V or at VDD. \[D\]

- R\_F makes the input common mode equal to the output common mode.
- If the outputs are near 0 V, the NMOS pair is off. M5 then supplies more current than the lower branch can sink.
- If the outputs are near VDD, the PMOS pair is off. M21 must then supply the missing current, but R7 limits M21.

The conditions for only one stable state are \[D\]:

```latex
I_S < I_K - \frac{I_{T,P}}{2} = 9 - 3 = 6\ \mu A
```

```latex
I_{S} + I_{J,max} > I_K + \frac{I_{T,N}}{2} = 9 + 3 = 12\ \mu A
```

| Split I\_S / I\_J (µA) | R7, R8 (kΩ) | Corners with more than one state | Result |
| --- | --- | --- | --- |
| 7 / 2 | 188 | 5 of 5 | Fail |
| 6 / 3 | 41 | 5 of 5 | Fail |
| 5 / 4 | 38 | 1 of 20 | Fail at sf, −40 °C, 3.0 V |
| 4 / 5 | 30 | 0 of 20 | Pass |

The design uses 4 / 5. The CMFB share increases from 22 % to 56 %. The upper current stays at 9 µA. The R7 and R8 values in the table are for the first unit resistor of 375 kΩ. The final unit is 280 kΩ, thus R7 = R8 = 22.4 kΩ. The CMFB loop has 32.8 dB gain, a 190 kHz crossover and 85° PM. A transient simulation starts the outputs at 0 V and at VDD in four corners. The outputs return to mid-supply in all eight cases. \[D: ngspice\]

### ⑥–⑬ Current and gm of each device

| Device | Unit currents | ID (µA) | gm/ID (S/A) | gm (µS) | Set by |
| --- | --- | --- | --- | --- | --- |
| M27, M28 | 6 | 6 \[D\] | 8 \[A\] | 48 \[D\] | ③ I\_T |
| M1–M4 | 3 | 3 \[D\] | 16 \[A\] | 48 \[D\] | ② GBW |
| M5, M6 | 4 | 4 \[D\] | 8 \[A\] | 32 \[D\] | ⑨ noise, latch condition |
| M21, M22 | 5 | 5 \[D\] | 8 \[A\] | 40 \[D\] | ⑬ CMFB authority |
| M15, M16 | 9 | 9 \[D\] | 8 \[A\] | 72 \[D\] | ⑨ KCL: 6 + 3 |
| M7, M8, M13, M14 | 6 | 6 \[D\] | 14 \[A\] | 84 \[D\] | ⑨ headroom |
| M9–M12 | 3 | 3 \[D\] | 15 \[A\] | 45 \[D\] | I\_C / 2 |
| M17–M20 | 48 | 48 \[D\] | 10 \[A\] | 480 \[D\] | ⑩ PM |
| M43, M44 | 2 | 2 \[D\] | 8 \[A\] | 16 \[D\] | ⑬ CMFB mirror |

⑩ and ⑪: gm\_out = 2 × 480 = 960 µS \[D\]. The minimum for 60° is 830 µS \[D\]. R\_Z = 2 / gm\_out = 2.08 kΩ \[D\].

The lowest I\_Q in 200 mismatch runs is 39.2 µA. This gives gm\_out ≈ 770 µS \[D\], which is 7 % less than the 830 µS minimum. The PM is then slightly less than the 60° typical value. The PM stays above the 50° minimum.

### Power

| Branch from VDD | Current (µA) | Tag |
| --- | --- | --- |
| M27 | 6 | D |
| M5 and M6 | 8 | D |
| M21 and M22 | 10 | D |
| M44 | 2 | D |
| M17 and M19 | 96 | D |
| M37 and M42 replica legs | 12 | D |
| M30, M32, M34, M45, M48 | 5 | D |
| IBIAS\_OTA | 1 | K |
| Total | 140 | D |

At 3.6 V, 140 µA is 0.50 mW \[D\]. The highest simulated corner is 160 µA, or 0.58 mW. This total does not include the IDAC.

### Differences between the hand model and the simulation

| Item | Cause | Action |
| --- | --- | --- |
| Latch | The hand model used one operating point | Split changed to 4 / 5 |
| Raw offset, 1.38 mV against 0.83 mV | The hand value uses A\_VT/√(W·L) for five pairs. It does not include the resistors and all model mismatch terms | Use the Monte Carlo value |
| Ripple, 151 mV against 130 mV | The 9-node model does not include the switches and the demodulator charge | Include 172 mV in the swing budget, for a 3σ offset of 4.1 mV |
| Noise, 28.3 against 24.5 nV/√Hz | The hand value uses the Enz and Temes approximation and five device pairs | TIA plus shot noise is 14.4 pA for 31 µA \[D\]. The limit is 30 pA |
| σ(I\_Q), 1.9 × higher | The hand value did not include the bias mirrors M46, M39 and M42 | Increase the area of these mirrors if you need a smaller spread |
| Hot headroom | At sf, 85 °C, V\_DS of M13 is only 0.035 V more than V\_DSsat. A\_OL falls to 102.5 dB | Accepted, because A\_OL is above the 90 dB typical value |
| Cold headroom | At sf, −40 °C, 3.0 V, M27 has 68 mV of margin at V\_CM = 1.50 V. V\_CM above 1.55 V causes a wrong output common mode | Use V\_CM = VDD/2. Change the V\_CM range in Table 5 |

### Checks that remain \[L\]

- Extraction from a real layout. The parasitics in the Switched simulation section are estimates.
- Transient noise with the chopper clocks.
- Real clock generator, level shifters and R\_F switches.
- IBIAS compliance with the harness models (H9).

## Device lookup queries

The HV LUT gives W for each device from ID, gm/ID, L, V\_DS and V\_SB. James removed the “no W and L” rule for this step. The queries use tt and 300 K.

The v5 netlist does not contain M23–M25. This section uses the v5 device names. M43 and M44 are the CMFB devices.

### Rules for the minimum values

- **gm/gds.** A\_OL must be 90 dB with 12 dB margin. With A2 = 38 dB, R\_o1 must be ≥ 14 MΩ, thus ≥ 28 MΩ for each half \[D\].
- **f\_T, output.** C1 must be ≤ 0.30 pF, thus ≤ 0.15 pF for each device. This gives f\_T ≥ 510 MHz \[D\].
- **f\_T, input.** C\_gg must be ≤ 0.25 pF, which is 5 % of C\_x. This gives f\_T ≥ 31 MHz \[D\].
- **f\_T, CMFB.** The M44 mirror pole is f\_T/6. The pole must be ≥ 10 × the 190 kHz crossover. This gives f\_T ≥ 11 MHz \[D\].
- **No limit.** “None” shows that the gate has a constant bias voltage, or that the gain does not depend on gds.

### Signal devices

ID is for one device. V\_DS and V\_SB are magnitudes from the simulated operating point.

| Device | ID (µA) | gm (µS) | gm/ID (S/A) | V\_DS (V) | V\_SB (V) | Min gm/gds | Min f\_T (MHz) | L (µm) | W from LUT (µm) | W × units used (µm) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| M1, M2 (P) | 3 \[D\] | 48 \[D\] | 16 \[A\] | 2.07 \[D\] | 0 \[D\] | 200 \[D\] | 31 \[D\] | 2 \[A\] | 54.8 \[D\] | 13.7 × 4 \[D\] |
| M3, M4 (N) | 3 \[D\] | 46 \[D\] | 15.5 \[A\] | 2.13 \[D\] | 0.56 \[D\] | 200 \[D\] | 31 \[D\] | 4 \[D\] | 19.2 \[D\] | 5.0 × 4 \[D\] |
| M5, M6 (P) | 4 \[D\] | 32 \[D\] | 8 \[A\] | 0.33 \[D\] | 0.28 \[D\] | 20 \[D\] | None \[D\] | 4 \[A\] | 14.3 \[D\] | 3.85 × 4 \[D\] |
| M7, M8 (P) | 6 \[D\] | 84 \[D\] | 14 \[A\] | 0.54 \[D\] | 0.63 \[D\] | 20 \[D\] | 50 \[A\] | 2 \[A\] | 44.2 \[D\] | 7.6 × 6 \[D\] |
| M9, M11 (P) | 3 \[D\] | 45 \[D\] | 15 \[A\] | 1.14 \[D\] | 0 \[D\] | None \[D\] | 100 \[A\] | 1 \[A\] | 12.1 \[D\] | 6.05 × 2 \[D\] |
| M10, M12 (N) | 3 \[D\] | 45 \[D\] | 15 \[A\] | 1.14 \[D\] | 1.00 \[D\] | None \[D\] | 100 \[A\] | 1 \[A\] | 4.3 \[D\] | 2.15 × 2 \[D\] |
| M13, M14 (N) | 6 \[D\] | 84 \[D\] | 14 \[A\] | 0.37 \[D\] | 0.63 \[D\] | 20 \[D\] | 50 \[A\] | 2 \[A\] | 12.2 \[D\] | 2.1 × 6 \[D\] |
| M15, M16 (N) | 11 \[D\] | 72 \[D\] | 8 \[A\] | 0.34 \[D\] | 0.28 \[D\] | 26 \[D\] | None \[D\] | 4 \[A\] | 11.4 \[D\] | 1.45 × 9 \[D\] |
| M17, M19 (P) | 48 \[D\] | 480 \[D\] | 10 \[A\] | 1.65 \[D\] | 0 \[D\] | 65 \[D\] | 510 \[D\] | 0.8 \[A\] | 43.2 \[D\] | 5.4 × 8 \[D\] |
| M18, M20 (N) | 48 \[D\] | 480 \[D\] | 10 \[A\] | 1.65 \[D\] | 0 \[D\] | 100 \[D\] | 510 \[D\] | 0.8 \[A\] | 15.6 \[D\] | 1.95 × 8 \[D\] |
| M21, M22 (P) | 5 \[D\] | 40 \[D\] | 8 \[A\] | 0.50 \[D\] | 0.11 \[D\] | 20 \[D\] | 9 \[D\] | 4 \[A\] | 16.9 \[D\] | 3.85 × 5 \[D\] |
| M27 (P) | 6 \[D\] | 48 \[D\] | 8 \[A\] | 0.62 \[D\] | 0 \[D\] | 100 \[A\] | None \[D\] | 4 \[A\] | 22.4 \[D\] | 3.75 × 6 \[D\] |
| M28 (N) | 6 \[D\] | 48 \[D\] | 8 \[A\] | 0.56 \[D\] | 0 \[D\] | 100 \[A\] | None \[D\] | 4 \[A\] | 8.8 \[D\] | 1.5 × 6 \[D\] |
| M43 (N) | 2 \[D\] | 16 \[D\] | 8 \[A\] | 1.65 \[D\] | 0.28 \[D\] | 20 \[A\] | 11 \[D\] | 4 \[A\] | 2.4 \[D\] | 1.45 × 2 \[D\] |
| M44 (P) | 2 \[D\] | 16 \[D\] | 8 \[A\] | 1.28 \[D\] | 0.11 \[D\] | None \[D\] | 11 \[D\] | 4 \[A\] | 6.6 \[D\] | 3.85 × 2 \[D\] |

- M21, M22 and M44 use the M5 unit, 3.85 µm. One unit size for one mirror family gives better matching.
- The LUT stops at V\_SB = 0.8 V. M10 and M12 have V\_SB = 1.00 V. Their gm/ID in the simulation is 15.5, so the error is small.
- M3 and M4 use L = 4 µm to decrease the offset. At L = 2 µm, the offset is 1.6 mV (1σ).

### Check against the simulation

| Device | gm/ID, simulated (S/A) | gm/gds, simulated | f\_T, simulated (MHz) | Result |
| --- | --- | --- | --- | --- |
| M1, M2 | 16.0 | 212 | 54 | Pass |
| M3, M4 | 15.0 | 2689 | 44 | Pass |
| M5, M6 | 7.8 | 63 | 47 | Pass |
| M7, M8 | 13.4 | 140 | 102 | Pass |
| M9, M11 | 15.1 | 164 | 423 | Pass |
| M10, M12 | 15.5 | 209 | 899 | Pass |
| M13, M14 | 12.7 | 84 | 226 | Pass |
| M15, M16 | 7.6 | 32 | 87 | Pass |
| M17, M19 | 9.7 | 74 | 1518 | Pass |
| M18, M20 | 8.9 | 131 | 3162 | Pass |
| M21, M22 | 8.1 | 190 | 48 | Pass |
| M27 | 7.9 | 237 | 49 | Pass |
| M28 | 7.7 | 138 | 93 | Pass |
| M43 | 7.9 | 591 | 102 | Pass |
| M44 | 8.1 | 396 | 49 | Pass |

### Bias network

Each replica uses the same L and the same current density as the device that it copies \[D\].

| Device | Function | ID (µA) | L (µm) | W × units (µm) |
| --- | --- | --- | --- | --- |
| M26 (N) | IBIAS\_OTA diode, VB4 | 1 \[K\] | 4 \[A\] | 1.45 × 1 \[D\] |
| M29, M31 (N) | Mirrors from VB4 | 1 \[D\] | 4 \[A\] | 1.45 × 1 \[D\] |
| M30 (P) | VB1 diode | 1 \[D\] | 4 \[A\] | 3.85 × 1 \[D\] |
| M34, M45 (P) | Mirrors from VB1 | 1 \[D\] | 4 \[A\] | 3.85 × 1 \[D\] |
| M33 (P) | VB2 cascode replica | 1 \[D\] | 2 \[A\] | 7.6 × 1 \[D\] |
| M32 (P) | VB2 triode device | 1 \[D\] | 4 \[A\] | 0.8 × 1 \[D\] |
| M35 (N) | VB3 cascode replica | 1 \[D\] | 2 \[A\] | 2.1 × 1 \[D\] |
| M36 (N) | VB3 triode device | 1 \[D\] | 8 \[A\] | 0.6 × 1 \[D\] |
| M46, M47 (N) | VB4T diode and mirror | 1 \[D\] | 4 \[A\] | 1.5 × 1 \[D\] |
| M48 (P) | VB1T diode | 1 \[D\] | 4 \[A\] | 3.75 × 1 \[D\] |
| M39 (N) | VB5 leg current | 6 \[D\] | 4 \[A\] | 1.5 × 6 \[D\] |
| M42 (P) | VB6 leg current | 6 \[D\] | 4 \[A\] | 3.75 × 6 \[D\] |
| M37 (P) | Replica of M17, ratio 1 : 8 | 6 \[D\] | 0.8 \[A\] | 5.4 × 1 \[D\] |
| M40 (N) | Replica of M18, ratio 1 : 8 | 6 \[D\] | 0.8 \[A\] | 1.95 × 1 \[D\] |
| M38 (P) | Replica of M9, ratio 2 : 1 | 6 \[D\] | 1 \[A\] | 6.05 × 4 \[D\] |
| M41 (N) | Replica of M10, ratio 2 : 1 | 6 \[D\] | 1 \[A\] | 2.15 × 4 \[D\] |

**Netlist change.** M45–M48 and R20 are new. The tails M27 and M28 have no source resistors. They cannot use VB1 and VB4, because these voltages include the drop across R11 and R9. VB1T and VB4T supply M27, M28, M39 and M42. R16 and R17 are removed. M32 and M36 are triode devices with their gates at VB2 and VB3, not at VB1 and VB4. TIA\_core\_v5.drawio shows the final netlist.

### Passive components

The source resistors use 280 kΩ for each 1 µA unit. Thus I·R = 0.28 V and gm·R = 2.2 \[D\]. The first value was 375 kΩ. At −40 °C, a high-resistance 375 kΩ unit becomes 506 kΩ. The output common mode then moves from 1.50 V to 1.74 V at sf, 3.0 V.

| Component | Value |
| --- | --- |
| R9–R15, R20 | 280 kΩ \[D\] |
| R3, R4 | 70 kΩ \[D\] |
| R5, R6 | 31.1 kΩ \[D\] |
| R7, R8 | 22.4 kΩ \[D: decreased to prevent the latch\] |
| R18 | 140 kΩ \[D: matches R9\] |
| R19 | 56 kΩ \[D: matches R7 and R8\] |
| RZ1, RZ2 | 2.08 kΩ \[D\] |
| CZ1–CZ4 | 4 pF \[D\] |
| C1a, C1b | 2 pF \[A\] |

Use sky130\_fd\_pr\_\_res\_xhigh\_po\_0p35 for the source resistors: L = 38 µm for 280 kΩ \[D: PDK model\]. Use 36 parts of 280 kΩ and 12 parts of 112 kΩ (L = 15.2 µm). The PDK gives ±15 % process spread and −0.25 %/°C \[K\]. ngspice does not apply this temperature coefficient. Scale R by hand in each temperature run.

C2a = C2b = 0.25 pF \[A: the DC correction time constant is 320 µs at 25 kHz\].

### Noise of the source resistors

The 280 kΩ poly resistors decrease the OTA noise. Do not replace them with pseudo-resistors.

A source resistor adds its own thermal noise. It also decreases the noise of its transistor by the factor (1 + gm·R). The second effect is larger. A larger resistor thus gives less noise.

```latex
\overline{i_n^2} = \underbrace{\frac{4kT\gamma g_m}{(1+g_mR)^2}}_{\text{transistor}} + \underbrace{\frac{4kT}{R}\left(\frac{g_mR}{1+g_mR}\right)^2}_{\text{resistor}}
```

The table gives the input noise of the OTA with f\_chop = 25 kHz. R\_F is noiseless in these runs \[D: ngspice\].

| Unit resistor | Chopped noise (nV/√Hz) |
| --- | --- |
| No source resistors | 40.4 |
| 100 kΩ | 32.1 |
| 200 kΩ | 29.4 |
| 280 kΩ, used | 28.3 |
| 375 kΩ | 27.4 |
| 280 kΩ, noiseless resistor (ideal limit) | 25.5 |

- The change from 375 kΩ to 280 kΩ increases the noise by only 3 %.
- At 31 µA and R\_F = 25 kΩ, the TIA noise is 14.4 pA. Noiseless resistors decrease it by less than 0.1 pA \[D\]. Shot noise is 13.9 pA of this total.
- The resistors R9–R15 and R20 add no differential noise, because their noise is common to the two sides.

**Pseudo-resistor.** A subthreshold transistor with a constant current has shot noise, 2qI. A poly resistor with a voltage drop V has less noise if V is more than 2kT/q = 52 mV:

```latex
\frac{4kT/R}{2qI} = \frac{2kT/q}{I R} = \frac{52\ mV}{280\ mV} = 0.19
```

| Element, 1 µA | Current noise (pA/√Hz) | Resistance over process and temperature |
| --- | --- | --- |
| Poly resistor, 280 kΩ | 0.24 \[D\] | 0.73 to 1.35 times nominal \[K, PDK\] |
| Pseudo-resistor | 0.57 \[D\] | Exponential in V\_T and temperature \[K\] |

A pseudo-resistor is for a node with almost no DC current, such as a very low high-pass corner. These sources carry 1 to 9 µA.

**Limit.** The PDK model has no 1/f noise for poly resistors \[L\]. The chopper moves the 1/f noise of R3–R8 to f\_chop.

### Procedure to find W

Use this procedure to repeat or change the sizing with `techsweep` LUT files.

1. Set GBW and C\_C. Calculate gm\_in, I\_T and SR.
2. Calculate each branch current with KCL. Check the two latch conditions.
3. Select gm/ID and L for each role from the table.
4. Size M17–M20 first. Their V\_GS values set the V\_DS of M9–M12, M13 and M7. Keep M32 and M36 in triode: M32 gate = VB2, M36 gate = VB3.
5. Size M37 and M40 as 1/8 of M17 and M18.
6. Size M9–M12, then M38 and M41.
7. Size the cascodes M7, M8, M13 and M14. Read their V\_GS from the LUT.
8. Select M32 and M36. Make V\_DS of M5 and M15 ≥ V\_DSsat + 0.1 V.
9. Size M5, M6, M15, M16, M21 and M22 at that V\_DS.
10. Size M1–M4, then M27 and M28.
11. Simulate the operating point. Put the simulated V\_DS and V\_SB into the LUT query. Repeat until W changes by less than 5 %.

```python
from pygmid import Lookup as lk
N = lk('nfet_g5v0d10v5.mat')
P = lk('pfet_g5v0d10v5.mat')

# M4: ID = 3 uA, gm/ID = 15.5, L = 4 um
id_w = N.lookup('ID_W', GM_ID=15.5, L=4, VDS=2.0, VSB=0.55)   # A/um
W = 3e-6 / id_w                                                # um
gain = N.lookup('GM_GDS', GM_ID=15.5, L=4, VDS=2.0, VSB=0.55)
```

If `lookup` gives the error “x must be strictly increasing”, change V\_DS by 25 mV. This occurs in 2 of 48 PMOS test queries, because adjacent table values are equal.

## sky130A and sky130B

The v5 schematic needs no change for sky130B. All device names, sizes and models are the same. Only the metal stack is different. But the Chipalooza harness uses sky130A, so confirm the variant before you start the layout.

### Differences between the two variants

The comparison uses the installed PDK files \[K\].

| Item | sky130A | sky130B | Effect on v5 |
| --- | --- | --- | --- |
| ngspice models | Base | No file is different | None |
| ReRAM between met1 and met2 | No | Yes | Do not use the RERAM layer (201/20) |
| Dielectric between met1 and met2 | 0.27 µm | 0.565 µm | Less coupling between met1 and met2 |
| Capacitance, met1 to met2 | 134 aF/µm² | 64 aF/µm² | Smaller wiring parasitics |
| Capacitance, met3 to substrate | 12.4 aF/µm² | 11.2 aF/µm² | 10 % less at the MIM bottom plate |
| Resistance of one via1 | 4.5 Ω | 9 Ω | Use two times more via1 on OUTP, OUTN, VDD and VSS |

### Simulation of v5 on both variants

| Quantity | sky130A | sky130B |
| --- | --- | --- |
| A\_OL | 121.21 dB | 121.21 dB |
| PM, 25 kΩ / 35 pF, C\_PD 75 pF | 61.17° | 61.17° |
| PM, the same step, ss, 85 °C, 3.0 V | 58.27° | 58.27° |
| CMFB crossover and PM | 190 kHz, 84.8° | 190 kHz, 84.8° |

These runs use real MIM capacitors with the met3 parasitic capacitance of each variant \[D: ngspice\]. The wiring is not included, because no layout exists.

### Capacitor polarity

The MIM capacitor has no DC polarity in the model. The two plates are different because only the bottom plate (met3) has a large parasitic capacitance to the substrate. It is 36 fF for 4 pF \[D\]. Connect the top plate, c0, to the sensitive node.

| Capacitor | Top plate, c0 (+) | Bottom plate, c1 (−) |
| --- | --- | --- |
| CZ1, CZ2 | A1, B1 | Z1 |
| CZ3, CZ4 | A2, B2 | Z2 |
| C1a, C1b | VCMFB | OUTP, OUTN |
| C2a, C2b | SCM | SCP, SCN |
| C\_F, each side | IINN, IINP | OUTP, OUTN side |

If all plates are reversed, the PM decreases by less than 0.2° and the ripple and offset do not change \[D: ngspice\]. The main reason for the rule is substrate noise: it must not go into the output gates, VCMFB or the photodiode nodes.

MIM corners. The PDK corners change each 1 pF unit from 0.88 to 1.12 pF. The minimum PM of the three critical steps is then 62.1° and 60.2° \[D: ngspice, tt transistors, C\_F constant\].

### Body connections

The well, tap and device rules are the same in sky130A and sky130B \[K: magic technology files\]. Thus the body connections are the same.

| Body net | Devices | Region |
| --- | --- | --- |
| VSS | All NMOS devices | p-substrate |
| VDD | All PMOS devices, except the five devices below | Common n-well |
| SP | M1, M2 | One separate n-well |
| A1 | M9 | Separate n-well |
| A2 | M11 | Separate n-well |
| N37 | M38 | Separate n-well |
| VSS | All poly resistors (body pin B) | Above the p-substrate |
| None | All MIM capacitors | No body pin |

Rules \[K\]:

- An NMOS body can have a net other than VSS only in a deep n-well. v5 does not use a deep n-well.
- Keep 2.0 µm or more between two 5 V n-wells on different nets.
- Put a metal-connected N+ tap in each n-well. Connect the tap to the body net of that well.
- Keep each diffusion less than 15 µm from its tap.

Effect of other connections \[D: ngspice\]:

| Connection | Minimum PM, tt | I\_Q, tt | M27 margin, sf, −40 °C, 3.0 V |
| --- | --- | --- | --- |
| v5 | 61.2° | 52.4 µA | 68 mV |
| M1, M2 body at VDD | 61.2° | 52.4 µA | 0 mV: do not use |
| M9, M11, M38 body at VDD | 61.1° | 51.7 µA | 68 mV: legal alternative |
| M9, M11 body at VDD, M38 body at N37 | 59.2° | 35.6 µA | 68 mV: do not use |

M38 is the replica of M9 and M11. Always connect the three bodies in the same way. The capacitance from the separate wells to the substrate is approximately 4 to 40 fF \[A: area estimate\]. It decreases the PM by less than 0.1° \[D: ngspice\].

### Decision

The repository sky130\_ocd\_chipalooza names only sky130A in its scripts, LVS and DRC (commit of 2026-12-21) \[K\]. If the wafer is sky130A and you extract with sky130B, the met1 to met2 capacitance is 52 % too low. Use the variant that the shuttle uses. Page 2 of TIA\_core\_v5.drawio gives the device map, which is correct for both variants.

## Switched simulation

The OTA operates correctly with real chopper switches and a switched CMFB. All values in this section are \[D: ngspice transient\], unless a tag shows a different source.

### Setup

| Item | Value | Tag |
| --- | --- | --- |
| Input chopper switch, NMOS / PMOS | 2 / 4 µm, L = 0.5 µm | A: small charge injection |
| Upper demodulator switch, NMOS / PMOS | 2 / 10 µm, L = 0.5 µm | A: V\_X is near VDD |
| Lower demodulator switch, NMOS / PMOS | 10 / 2 µm, L = 0.5 µm | A: V\_Y is near V\_SS |
| CMFB switches, NMOS / PMOS | 1 / 1 µm, L = 0.5 µm | A: smallest charge injection |
| f\_chop | 25 kHz | K: Table 5 |
| Dead time between phases | 2 ns; clock edges 1 ns | A: a few standard-cell delays |
| Wiring capacitance | 100 fF on X, Y, SP, SN, INP, INN; 50 fF on A, B and the cascode sources; 200 fF on bias lines | A: no layout exists |
| Clock coupling difference | 1 fF to one side of INP, X, Y | A: no layout exists |

### Results at tt, 27 °C, 3.3 V, C\_PD = 75 pF

| Case | Average output offset | Ripple, peak differential | Output common mode |
| --- | --- | --- | --- |
| 25 kΩ / 35 pF, no raw offset | 4.5 µV | 0.6 mV | 1.637 V |
| 25 kΩ / 35 pF, 3.6 mV raw offset | 4.4 µV | 24 mV | 1.637 V |
| 25 kΩ / 35 pF, wiring × 3 | 13 µV | 1.8 mV | 1.638 V |
| 1 MΩ / 5 pF, no raw offset | 165 µV | 0.7 mV | 1.637 V |
| 1 MΩ / 5 pF, 3.6 mV raw offset | 163 µV | 149 mV | 1.637 V |
| 2 MΩ / 5 pF, 3.6 mV raw offset | 344 µV | 151 mV | 1.637 V |

- The chopper removes the raw offset. The remaining offset is from clock coupling.
- The offset increases with R\_F, because the coupled charge is an input current: 165 µV / 2 MΩ = 82 pA.
- At 1 MΩ and 2 MΩ, the offset is more than the 100 µV typical value. It is less than the 1000 µV maximum.
- With three times the wiring and coupling, the offset at 1 MΩ is 440 to 540 µV over the corners. Make the clock lines symmetrical at INP and INN.
- The 9-node model of the Noise section gives 119 mV and 130 mV for the same raw offset. It is approximately 20 % and 14 % low. With the 3σ offset of 4.1 mV, the ripple becomes 172 mV. This is 12 % of the 1.4 V peak swing.
- A dead time from 0.5 to 50 ns does not disturb the output common mode after it settles. V\_X and V\_Y move more when the dead time increases. Keep the dead time at 10 ns or less.
- THD is less than 0.001 % at 2.8 Vpp and 3.1 Vpp, 1 kHz, with an ideal R\_F. The real R\_F and its switches will set the THD.

### Corners

The runs use five process corners, 3.0 V and 3.6 V, and two resistor extremes: 1.35 × R at −40 °C and 0.73 × R at 85 °C.

| Check | Result |
| --- | --- |
| Ripple with 3.6 mV raw offset, 1 MΩ | 147 to 152 mV in 40 runs |
| Start with outputs at 0 V and at VDD, clocks on | Settles within 11 mV of VDD/2 in 20 of 20 runs |
| States of the output common mode, DC map | One state in 40 of 40 corners |
| Supply current | 160 µA maximum |

### Mismatch, 100 runs, 1 MΩ / 5 pF

Each transistor unit and each resistor part has its own random value. The resistors are sky130\_fd\_pr\_\_res\_xhigh\_po\_0p35.

| Quantity | Result |
| --- | --- |
| Average output offset | 164 µV mean, 16 µV (1σ), 198 µV maximum |
| Ripple, peak | 37 mV median, 92 mV at 95 %, 132 mV maximum |
| Output common mode | 1.584 to 1.665 V |

The hand value of the Noise section is 12.6 µV. The simulated spread is 16 µV, because it also includes the resistors and the switched paths.

Resistor mismatch adds little. In 200 static runs, the raw offset (1σ) is:

| Resistors | Raw offset (mV) | σ(I\_Q) |
| --- | --- | --- |
| No resistor mismatch | 1.23 | 8.1 % |
| 0.35 µm wide | 1.38 | 8.4 % |
| 0.69 µm wide | 1.26 | 8.1 % |

Use 0.35 µm. The 0.69 µm width uses 4.6 times more area and decreases the raw offset by only 9 %.

## Independent review

A separate reviewer derived A1, p2, the I\_Q loop and the TIA noise from Fig. 2 and Table 5 only. The reviewer did not read this note. The reviewer then used the device data of the 375 kΩ version.

| Quantity | Reviewer | Note | Simulation, same version | Result |
| --- | --- | --- | --- | --- |
| A1 | 75.3 dB | 78 dB target | 77.8 dB | Agrees within 3 dB; the reviewer gives gds of M13 and M15 as the main cause |
| A2 | 39.4 dB | 39.4 dB | — | Agrees |
| p2, 25 kΩ / 35 pF | 2.48 MHz | 2.52 MHz | — | Agrees |
| LHP zero | 18.9 MHz | 19 MHz | — | Agrees |
| PM, 25 kΩ / 35 pF, C\_PD 75 pF | 61.7° | 61.3° | 61.1° | Agrees |
| PM, 1 MΩ / 5 pF, C\_PD 75 pF | 63.8° | 64.1° | 63.5° | Agrees |
| I\_Q | 48.1 to 48.7 µA | 48 µA | 52 µA | Same loop equation; the simulation includes the V\_DS difference |
| TIA noise at 31 µA | 14.35 pA | 14.4 pA | — | Agrees |
| TIA noise at 93 µA | 24.4 pA | 24.3 pA | — | Agrees |
| V\_out,diff / i | 2·R\_F | 2·R\_F | 2·R\_F | Agrees |

The reviewer found the same input wiring fault in Fig. 2 and the same feedback polarity as this note.

### New finding: R\_F and C\_F codes

RF\_SEL and CF\_SEL are independent codes in the proposal. Four of the 16 pairs do not meet the 50° minimum \[D: ngspice, tt\].

| R\_F | C\_F | PM, C\_PD = 75 pF | PM, C\_PD = 10 pF |
| --- | --- | --- | --- |
| 25 kΩ | 5 pF | 17.0° | 37.6° |
| 100 kΩ | 5 pF | 26.1° | 54.1° |
| 25 kΩ | 15 pF | 36.6° | 62.7° |
| 350 kΩ | 5 pF | 43.5° | 73.5° |

25 kΩ with 25 pF gives 51.6°, which has almost no margin.

**Correction.** Set the minimum C\_F from the R\_F code. Use this logic for each bit:

```latex
CF_{sw}[i] = CF\_SEL[i] + \overline{RF\_SEL[i]}, \qquad i = 0, 1
```

The plus sign is a logical OR. One nand2b cell for each bit is sufficient (A\_N = CF\_SEL, B = RF\_SEL). The switches of C\_2 and C\_3 use CF\_sw.

| RF\_SEL | R\_F | Available C\_F | Minimum PM, all CF\_SEL codes |
| --- | --- | --- | --- |
| 00 | 25 kΩ | 35 pF | 61.2° |
| 01 | 100 kΩ | 25, 35 pF | 73.5° |
| 10 | 350 kΩ | 15, 35 pF | 74.8° |
| 11 | 1 MΩ | 5, 15, 25, 35 pF | 63.5° |

The PM values are the lower of the results at C\_PD = 10 pF and 75 pF \[D: ngspice, tt\]. All 16 code pairs are then above 60°. With CF\_SEL = 00, the logic gives the pairs of Table 2 in the proposal. The user can only add C\_F. No code can make the TIA unstable. The Sheet tab “RF-CF codes” shows all pairs.

### Audit of the equations and tags

| Check | Result |
| --- | --- |
| Dimensions | All equations are consistent (50 terms, checked with the pint unit library) |
| Symbols | C\_1 had two meanings. The CMFB capacitor is now C\_SC or C\_1a. The Small-signal section now gives the unit of p, z and GBW |
| CMFB equation | The mirror ratio I\_21/I\_44 was missing. It is 2.5 in the final design |
| Tags without a value | Six rows “pending grill” in Branch currents now have values and reasons |
| Incorrect statement | The device table called M5 and M6 the largest OTA noise source. M4 is the largest, with 56 % of the chopped noise power |

### v5 audit of all sections

The first v5 update changed only labels and pointers in the sections from Small-signal to Noise. The numbers in those sections were from v3 and v4. This audit calculated all numbers again with the v5 netlist (2026-12-25).

| Section | Type of change | What changed for v5 |
| --- | --- | --- |
| Method | Substantial in 8 steps | A2 is not limited by RF. The binding step is C\_PD = 75 pF, not 10 pF. R\_Z = 2/gm\_out. W comes from the LUT. The PGA column and the step order did not change |
| Ontology | Headroom substantial; device roles and KCL correct before the audit | H1, H2 and H6 now use V\_CM = VDD/2 and no tail resistors. H1 is the tightest condition |
| Small-signal | Equations: no change. All numbers: substantial | A0 from 104 dB to 121 dB. A0 now changes with the g\_m9 : g\_m10 split, by up to 4.2 dB |
| Phase margin | Equations: no change. All tables: substantial | gm\_out 0.552 to 0.96 mS; load 5 to 30 pF; R\_Z 3.62 to 2.08 kΩ; worst PVT 56.3° to 57.1°. The reason for C\_C = 8 pF is now noise, not minimum current. R\_Z has almost no effect on the PM |
| Class-AB | Loop equations: no change. All results: substantial | I\_Q 27.6 to 48 µA (simulated 52 µA); ratio 5.5 : 1 to 8 : 1; minimum current 0.56 to 0.58–0.68·I\_Q; SR 0.63 to 0.75 V/µs. gm\_out decreases by 1.2 % when the output sinks current. The EKV curves are replaced by ngspice |
| CMFB loop | Substantial | G\_m,CMFB 7.5 to 9.8 µS; crossover 136 to 190 kHz. The DC gain is 33 dB, not 81 dB, because the positive loop through RF limits it |
| Noise and offset | Equations: no change. All results: substantial | 21.9 to 28.3 nV/√Hz; raw offset 0.80 to 1.38 mV; ripple 101 to 151 mV; M13 weight and headroom are new. IDAC results did not change |
| V\_CM limit | Substantial: tighter | From 1.60 V to 1.55 V at 3.0 V. The first value did not include the ss and sf corners |
| Budget, Device lookup | Correct before the audit; small corrections | Hand noise and offset; gm\_out minimum 0.82 to 0.83 mS; f\_T limit of the CMFB devices 9 to 11 MHz |
| Switched simulation, R\_F and C\_F codes | Correct before the audit | Already simulated with v5. Only the comparison with the hand values changed |
| Hogervorst comparison | Name and four values | Column “v3” is now “v5” |

# LUT expansion spec

This tab contains the sweep ranges that the high-voltage SKY130 LUT must cover. The ranges come from the device lookup queries in the Derivation tab.

## Status

The HV tables are in the Murmann repository, folder starter\_files\_open\_source\_tools/sky130/simulation: nfet\_g5v0d10v5.mat and pfet\_g5v0d10v5.mat. The file structure is the same as for the 1.8 V devices.

## Sweep

| Item | Value | Reason |
| --- | --- | --- |
| Devices | nfet\_g5v0d10v5, pfet\_g5v0d10v5 | All TIA core devices |
| Tool and models | ngspice 44.2; sky130A combined models, tt | Same as the 1.8 V tables |
| Temperature | 300 K | Same as the 1.8 V tables |
| W, number of fingers | 5 µm, 1 | Same as the 1.8 V tables |
| L (µm) | 0.5, 0.6, 0.8, 1, 2, 4, 8 | 8 µm is for the IDAC. Seven values keep each file below 100 MB |
| V\_GS, V\_DS | 0 to 5 V, step 25 mV | Full device rating, as in the gf180mcuD 5 V tables |
| V\_SB | 0, 0.4, 0.8 V | The 1.8 V tables stop at 0.4 V. M3, M4, M10 and M12 need approximately 0.6 V |

The table shows the sweep that exists now. All values in the table are \[K\], because the files contain them.

## Ranges that cover every query row

The bias values are from the simulated operating point at tt, 27 °C, 3.3 V \[D: ngspice\].

| Quantity | Smallest in the design | Largest in the design | Recommended sweep | Tag |
| --- | --- | --- | --- | --- |
| L (µm) | 0.8 (M17–M20) | 8 (M36, IDAC) | 0.5, 0.6, 0.8, 1, 2, 4, 8 | D |
| V\_GS (V) | 1.00 (M40) | 1.64 (M32) | 0 to 3.6, step 0.025 | D |
| V\_DS (V) | 0.33 (M5) | 2.13 (M3, M4) | 0 to 3.6, step 0.025 | D |
| V\_SB (V) | 0 | 1.00 (M10, M12, M41) | 0, 0.4, 0.8, 1.2 | D |
| Temperature (K) | 233 | 358 | 300 for sizing; 233 and 358 for headroom | D: Table 5 |
| Corner | — | — | tt for sizing; ss, ff, sf, fs for headroom | A: standard process set |
| W, fingers | 0.6 µm (M36) | 13.7 µm (M1, M2) | 5 µm, 1 finger | K: same as the 1.8 V tables |

The largest supply is 3.6 V \[K, Table 5\]. A 0 to 3.6 V range with four V\_SB values has 0.70 times the points of the present files \[D: 145² × 4 against 201² × 3\]. Thus the files stay below 100 MB.

## Stored parameters

The files keep the structure of the 1.8 V files \[K\].

| Group | Names |
| --- | --- |
| Axes | L, VGS, VDS, VSB |
| Conditions | INFO, CORNER, TEMP, W, NFING |
| Current and voltage | ID, VT |
| Conductances | GM, GMB, GDS |
| Capacitances | CGG, CGB, CGD, CGS, CDD, CSS |
| Noise | STH, SFL |

## Query rows outside the default sweep

The default sweep is the sweep of the 1.8 V notebook: L ≤ 3 µm, V\_GS and V\_DS ≤ 1.8 V, V\_SB ≤ 0.4 V \[K\].

| Limit | Rows outside the default | Value |
| --- | --- | --- |
| V\_DS ≤ 1.8 V | M1, M2 | 2.07 V |
| V\_DS ≤ 1.8 V | M3, M4 | 2.13 V |
| V\_DS ≤ 1.8 V | M45 | 1.99 V |
| V\_DS ≤ 1.8 V | M47 | 2.06 V |
| V\_SB ≤ 0.4 V | M3, M4 | 0.56 V |
| V\_SB ≤ 0.4 V | M7, M8, M13, M14, M33, M35 | 0.63 V |
| V\_SB ≤ 0.4 V | M10, M12, M41 | 1.00 V |
| L ≤ 3 µm | M3–M6, M15, M16, M21, M22, M27, M28, M43, M44 | 4 µm |
| L ≤ 3 µm | M26, M29–M32, M34, M39, M42, M45–M48 | 4 µm |
| L ≤ 3 µm | M36 | 8 µm |

- No row is outside the default V\_GS range.
- Only M9, M11, M17–M20, M37, M38 and M40 are fully inside the default range.
- In the present HV files, only M10, M12 and M41 are outside. Their V\_SB is 1.00 V and the files stop at 0.8 V.

## Checks

| Check | Result |
| --- | --- |
| 14 values printed in lookup\_examples.ipynb (nfet\_01v8, pfet\_01v8) | All equal |
| Complete nfet\_01v8 table, simulated again | Same fields and shapes. At least 99.989 % of the entries in each array are identical. The largest difference in a significant value is 4 % in a few C\_GS entries |
| HV tables | 848 421 points each, no missing values in I\_D |
| Noise section data (older binned models) | V\_GS agrees within 10 mV. The 1/f coefficient K agrees within 5 % |

### Binning and I\_D/W scaling

This check uses ngspice at the bias of each query row \[D\]. It compares the 5 µm reference device with the unit device at the same voltages.

| Unit device | I\_D/W, unit against 5 µm | I\_D/W, five times wider against unit | gm/I\_D, 5 µm to unit (S/A) |
| --- | --- | --- | --- |
| NMOS 5 / 4 (M3) | 0 % | +5 % | 14.97 to 14.97 |
| NMOS 1.45 / 4 (M15) | −12 % | +16 % | 7.50 to 7.53 |
| NMOS 2.1 / 2 (M13) | −3 % | +7 % | 12.80 to 12.83 |
| NMOS 2.15 / 1 (M10) | −20 % | +9 % | 14.25 to 15.52 |
| NMOS 1.95 / 0.8 (M18) | −16 % | +6 % | 8.87 to 8.93 |
| PMOS 13.7 / 2 (M1) | −14 % | −2 % | 15.58 to 16.01 |
| PMOS 3.85 / 4 (M5) | +5 % | −11 % | 8.15 to 7.88 |
| PMOS 7.6 / 2 (M7) | −10 % | −3 % | 12.98 to 13.45 |
| PMOS 6.05 / 1 (M9) | −6 % | −24 % | 14.81 to 15.07 |
| PMOS 5.4 / 0.8 (M17) | −1 % | −4 % | 9.62 to 9.67 |

I\_D/W is not constant with W at a constant V\_GS. The model changes V\_T with W. Obey these rules:

- Use the LUT to find the total W.
- Make each device from parallel units with one unit W. Do not make one wide device.
- Use the same unit W and L in each replica pair. The ratio is then the number of units.
- Simulate the operating point after each lookup.

The LUT f\_T is up to 33 % lower than the f\_T in the Noise scripts. The NMOS gm/gds is different: 2 times higher at L = 1 µm and 1.4 to 1.5 times higher at L = 4 µm. The LUT adds the overlap capacitance to C\_GG. Use the LUT value.

## Limits

- The tables contain only the tt corner at 300 K. Headroom at −40 °C and in ss needs separate simulations.
- The NMOS gm/Id has a maximum of approximately 18.5 S/A.
- At very low current and long L, the gm/Id curve folds back. Do not use the tables below approximately 1 nA/µm.
- The two schematic files (.sch) are in the repository. Export the images (.png) from xschem.
