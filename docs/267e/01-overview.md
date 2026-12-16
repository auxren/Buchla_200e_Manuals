# Overview

The 267e is a source of uncertainty with two filters attached. It has four kinds of function, according to Buchla's guide:

- **Noise.** Three flavours of noise: integrated white noise, tilted toward the low end of the spectrum (the guide gives -3 dB per octave); "musically flat" noise, with constant energy per octave; and white noise, which is electrically flat and so sounds weighted toward the high end (+3 dB per octave). The guide calls the flat noise a particularly useful source for further processing.
- **Fluctuating random voltages.** Two independent sections, **A** and **B**, each producing a continuously changing random voltage. A voltage-controlled "probable rate of change" runs from barely perceptible drift to rapid fluctuation (the guide gives 0.05 Hz to 50 Hz as the bandwidth range).
- **Stored random voltages.** A pulse applied to a section samples its random voltage and holds it, giving stepped random voltages with a time correlation you control by the timing and speed of the pulses.
- **Two voltage-controlled filters.** Each has a centre frequency (31 Hz to 4 kHz, from the guide), a bandwidth (from a few octaves down to about a semitone, from the guide), and modulation of amplitude, frequency or bandwidth. With nothing patched to a filter input, it listens to the flat white noise.

An external control voltage can be passed through a random section unchanged, fully randomised, or mixed in between. See [Random voltages](03-random-voltages.md).

## What the processor does

The 267e has a microprocessor that reads the panel, stores presets and talks to the 200e bus, as every 200e-series module does. On this module it also sits inside the signal path:

- The processor reads the panel knobs and the control voltage inputs and writes ten control voltages to digital-to-analogue converters. Each knob setting and its control voltage input are added together by the firmware before they reach the converter.
- The random sections are generated in software: the processor samples the noise source and glides between successive random targets.
- The firmware refreshes all of this about every 1.8 ms, so every control voltage path has that update rate.

The audio itself (the noise, and the signal passing through the filters) is analogue and does not go through the processor.

> [!NOTE]
> The firmware cannot tell which jack or knob each of the ten converter outputs belongs to, and the firmware notes explicitly say panel names are inferred. This manual states only what the guide names and what the firmware shows. See [Panel reference](02-panel-reference.md).

## What this manual does not cover

Buchla's guide describes the 266e Source of Uncertainty, a sibling module, on the page before the 267e. The 266e has quantized random voltages (sections C and D) and stored random voltages with skew, degree and chaos controls (sections E and F). The 267e's own page does not mention any of these, and the firmware has no such code: only the two fluctuating sections A and B and their pulse sampling were found. Do not expect 266e features on a 267e.

## Where to go next

- Panel controls and jacks: [Panel reference](02-panel-reference.md)
- Using the random sections: [Random voltages](03-random-voltages.md)
- Using the filters: [Filters and modulation](04-filters-and-modulation.md)
- Saving and recalling settings: [Presets, backup and the bus](05-presets-and-bus.md)
- Updating the firmware: [Firmware and updates](06-firmware-and-updates.md)
