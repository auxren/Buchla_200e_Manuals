# Overview

## Two names, one module

The module's formal name is the **260e Duophonic Pitch Class Generator**. Buchla's 200e User's Guide heads its section "Model 260e Barber Pole Module". Both names describe the same thing.

- **Pitch class generator.** Each of the two generators produces one pitch in every perceivable octave at once, rather than one pitch in one octave.
- **Barber pole.** The name comes from the spiral on a barber's pole, which seems to climb forever while going nowhere. The auditory version is the Shepard tone illusion: each note in a series seems higher than the one before it, yet the series never leaves its range. It also works downward. This is what the module is mainly built to make.

## What the module offers

According to Buchla's guide:

- Two independent voltage-controlled pitch class generators ("duophonic").
- Frequency modulation inputs.
- A five-band spectrum-shaping (equalization) facility.
- A **barber pole** mode, in which an internal computer takes over the pitch of both generators and issues pulses to trigger an external envelope generator. The guide suggests a 281e Quad Function Generator driving a voltage-controlled amplifier such as a 292e. Only the left FM input is active in this mode, and it affects both generators.
- A **continuous** mode, in which one generator descends while the other ascends, or the reverse. The guide gives the rate of change as variable up to 2.5 octaves per second in either direction and voltage controllable, with the pitch interval adjustable from quarter-tones to tritones.
- Storing of all knob and switch settings as presets, recalled from a 225e or 206e preset manager. See [Presets, Remote Enable and the bus](04-presets-and-bus.md).

What is inside the module, as far as the firmware shows: the processor plays two sampled waveform tables out of two digital-to-analogue converters, and the pitch of each is set by how fast the table is played. The pitch is therefore generated digitally and has no volt-per-octave pitch calibration of its own.

> [!IMPORTANT]
> **Needs verification:** the guide says the generators are voltage controlled and that the rate is voltage controllable. The firmware analysis found no 1 V/octave pitch input path and does not say which jacks feed the processor. Treat which jacks control what as unconfirmed until checked on a module.

## Using it in a patch

In barber pole mode the module is meant to be gated by an external envelope: the guide describes its pulse outputs triggering an envelope generator that opens an amplifier, so that the Shepard steps are heard as separate notes. Chapter 3 covers the two modes. [Panel reference](02-panel-reference.md) lists what is known about the controls.
