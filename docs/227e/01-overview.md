# Overview

## What the module does

The 227e sits at the end of the signal path and prepares the sound for your speakers or monitoring system. It handles:

- **Eight line-level inputs.** Four are the *primary inputs*, each of which can be placed in two-dimensional (front/rear, left/right) space by knob or by control voltage. The other four form a separate *submixer* with a single output. Submixer inputs can optionally be routed into the four main outputs.
- **Four outputs**, labelled A, B, C and D. A and B are the front pair, C and D the rear pair.
- **Master level and equalisation** for the front and rear pairs, including a spectral tilt control to tame the excess treble that electronic sounds often have.
- **Metering and monitoring.** VU meters on each channel, and a headphone section that can follow the front, the rear or all channels.
- **A microphone preamp** with an envelope detector and level indication.

Activity indicators on the module help you assign the four main outputs correctly on the bus.

> [!IMPORTANT]
> **Diagram needed:** a labelled drawing of the 227e front panel showing the master section, headphones, microphone preamp, submixer, the four primary inputs with their blue, location and swirl controls, and the Remote Enable switch.

## What is stored and what is not

The module keeps some settings in presets and deliberately leaves others out. This is the most useful thing to know before you build a preset.

| Stored in a preset | Not stored in a preset |
|---|---|
| The blue knobs: the four signal-input levels | The grey knobs: master equalisation and master levels |
| The location and swirl settings of the four primary inputs | Headphone selection |
| The submixer's "in the mix" switch | Microphone preamp gain |
| Pan mode on or off for each swirl input (new in 30.1C2) | Submixer pot settings |

See [Presets, backup and the bus](05-presets-and-bus.md) for how presets are stored and recalled.

## Community firmware versus stock

This firmware is Buchla's own 227E firmware **30.1** (the 2019-06-04 download) with community changes. Everything not listed as a change is identical to Buchla's 30.1, byte for byte. The module reports its version as **30.1C2**: Buchla's version, then `C` for a community build, then a revision number.

What the community builds changed, in terms of what you notice:

- **Quick button taps are no longer missed** (30.1C1 and later). The panel believes a button change after two consecutive looks instead of three.
- **Pan mode** on the swirl inputs (30.1C2). See [Pan mode](04-pan-mode.md). *New in 30.1C2.*
- **A short press of a swirl button acts on release**, not on press (30.1C2), because the module must tell a short press from a hold. *Changed in 30.1C2.*
- **Two bus preset safety fixes** (30.1C2): RESTORE no longer writes stale data after a failed card read, and the block-move and exchange commands refuse slot numbers that do not exist. See [Presets, backup and the bus](05-presets-and-bus.md).

Sound, the other buttons, the presets of the standard modes and the rest of the bus behaviour are unchanged.

> [!WARNING]
> 30.1C2 is a pre-release, tested on one module. See [Known issues](07-known-issues.md#how-much-has-been-tested).
