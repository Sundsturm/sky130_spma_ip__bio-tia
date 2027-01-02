#!/usr/bin/env python3
"""Noise of a chopped amplifier from ngspice .noise results (ngspice has no periodic noise analysis).

usage: chopped_noise.py PREFIX
Input:  PREFIX.rt    transimpedance at 10 Hz in ohm
        PREFIX.n0    'print all' of .noise, 0.5-20 Hz, integrated for each device, referred to a voltage at the input
        PREFIX.n<k>  the same in a 40 Hz band around harmonic k of the clock
Output: PREFIX.data  noise in A: all, chopped devices, other devices of the core with the feedback resistors; density in V/sqrt(Hz)

A chopped device appears at the output with S = 8/pi^2 * sum over odd k of S(k*fchop)/k^2.
The devices after the demodulators and the feedback resistors keep their noise at 0.5-20 Hz.
"""
import math, re, sys
CHOPPED = {'xm1', 'xm2', 'xm3', 'xm4', 'xm5', 'xm6', 'xm15', 'xm16', 'xr3', 'xr4', 'xr5', 'xr6', 'xchi', 'xchu', 'xchl'}
# ngspice gives NaN for some switches of the cascode choppers. Their noise is less than 1 nV/sqrt(Hz), thus it is zero here.
# NaN for a different device stops the script.
INNER = {'xchu', 'xchl'}
HARMONICS = (1, 3, 5, 7, 9, 11)
BAND, WIDTH = 19.5, 40.0

def power(path):
    """Return (total, chopped devices) in V^2."""
    total, chopped = float('nan'), {}
    for name, value in re.findall(r'^(inoise_total\S*) = (\S+)', open(path).read(), re.M):
        value = float(value)
        if name == 'inoise_total':
            total = value ** 2
            continue
        if name.startswith('inoise_total.m.') and name.split('.')[-1].startswith('msky130'):
            parts = name.split('.')[2:-1]
        elif name.startswith('inoise_total_') and not name.endswith(('_thermal', '_1overf')):
            parts = name.split('.')[1:]
        else:
            continue                      # parts of a device that the device total already contains
        device = re.sub(r'\[\d+\]$', '', parts[1] if parts[0] == 'x1' and len(parts) > 1 else parts[0])
        if device in CHOPPED:
            if math.isnan(value) and device in INNER:
                value = 0.0
            chopped[device] = chopped.get(device, 0) + value ** 2
    missing = CHOPPED - set(chopped)
    if missing:
        sys.exit('no noise data for ' + ', '.join(sorted(missing)))
    return total, sum(chopped.values())

prefix = sys.argv[1]
rt = float(open(prefix + '.rt').read())
total, base = power(prefix + '.n0')
density = {k: power(f'{prefix}.n{k}')[1] / WIDTH for k in HARMONICS}
# above the last harmonic the noise is white
tail = sum(1 / k ** 2 for k in range(HARMONICS[-1] + 2, 20001, 2)) * density[HARMONICS[-1]]
s = 8 / math.pi ** 2 * (sum(density[k] / k ** 2 for k in HARMONICS) + tail)
other = total - base
result = [math.sqrt(s * BAND + other) / rt, math.sqrt(s * BAND) / rt, math.sqrt(other) / rt, math.sqrt(s)]
if not all(map(math.isfinite, result)):
    sys.exit('result is not a number')
open(prefix + '.data', 'w').write(' '.join(f'{x:.6g}' for x in result) + '\n')
