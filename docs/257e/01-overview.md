# Overview

The 257e is a control voltage (CV) processor. It has no audio path: every input and output is a CV or a pulse. A processor inside the module reads the inputs, does the arithmetic and drives the outputs, so what each section does is set by firmware.

## What is on the module

| Sections | Job |
|---|---|
| **A and B** | Select or blend two input voltages, then pass the result through a transfer function with an optional breakpoint. The guide says they work like the sections of the 256e. See [Sections A and B](03-transfer-function.md). |
| **C to H** | Six independent slew limiters. The rising and falling slew times are set by knobs and by CV, and the knobs are shared between pairs of sections. Each has a pulse output that can fire when the output voltage reverses direction. See [Sections C to H](04-slew-and-auto-pulse.md). |
| **Remote Enable** | A button and light that connect the module to a preset manager. See [Presets](05-presets-and-bus.md). |

## What it is good for

- Inverting, scaling and offsetting a CV, or multiplying two CVs together.
- Turning one CV into a bent, two-segment response, for example to make a knob or envelope act on a pitch or a level in a non-linear way.
- Smoothing a CV, or making it lag. Matching rise and fall times turn a square wave into a sine-like wave. A fast fall with a slow rise gives a sawtooth-like wave.
- Making a pulse each time a CV turns around (a peak or a trough).

## How this manual is arranged

Sections A and B are the same kind of section, so chapter 3 describes A once and applies it to B. Sections C to H are likewise six copies of one design, described once in chapter 4. Chapter 2 lists every panel control.

> [!IMPORTANT]
> **Diagram needed:** a labelled panel diagram showing sections A and B, sections C to H with their paired knobs, the Remote Enable button and the jacks.

## Firmware in this manual

This manual describes community firmware **30.2C2**. The module reports its version as 30.2C2. See [Firmware and updates](06-firmware-and-updates.md) for what the community builds change from Buchla's 30.2, and for the test status, which is thin: 30.2C2 has not been run on a module.

## Things to know before you start

- The processor reads the panel and applies the settings, so when the module starts up it uses its first stored preset rather than the knob positions. A knob has an effect once you turn it. See [Presets](05-presets-and-bus.md#knobs-after-a-recall-and-at-power-up).
- Installing firmware erases the presets. Back them up first. See [Firmware and updates](06-firmware-and-updates.md#before-you-update).
