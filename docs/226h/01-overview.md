# Overview

## What the 226h does

The 226h sits on the 200e internal bus. Buchla's guide mentions it in two places only: as one of the devices (with the 218e) whose note messages can appear on the internal buses A to D, and so on a 225m's USB-MIDI output, and as a module that other modules (the 259e, for example) hear note-on messages from when they are remote enabled. The guide describes no panel, so this chapter is built from the firmware.

From the firmware, the module:

- reads **six pitch CV inputs** through an external 12-bit converter and turns each into a note number, assuming 1.2 V per octave over a 0 to 10 V range;
- has **six gate inputs** whose rising edges the firmware time-stamps (they are inferred to be the gates that go with the six pitch inputs);
- sends **MIDI messages** on the bus, not a CV out: it has no DAC;
- has **two buttons**, a **rotary encoder** and **ten panel LEDs**;
- keeps a **per-input gain trim** in flash, which you set with the encoder in a calibration mode (see [calibration](03-cv-notes-and-calibration.md#calibrating-the-gains)).

The guide says the 226h sends its note messages "if enabled". The firmware evidence does not show what the enabling is.

> [!IMPORTANT]
> **Needs verification:** how note sending is switched on and off on the panel, and the MIDI channel and message details (velocity, gate length, controller numbers) the module uses. None of this is in the release notes or the firmware analysis notes.

## What the community firmware changes

Community firmware 30.1C2 is Buchla's 30.1 with two changes, and nothing else:

1. Fast turns of the rotary encoder are no longer dropped (*New in 30.1C1.*).
2. Bus Copy and Exchange commands whose slot numbers fall outside the 30-slot preset bank are ignored (*New in 30.1C2.*).

A later beta, 30.1C3, adds a power-up LED twinkle; it is not in the catalog. See [Firmware and updates](05-firmware-and-updates.md).

> [!WARNING]
> No 226h community build has been run on a module yet. They have been checked only in a software emulator (30.1C2 was also independently reviewed). Flash one only if you can afford to reflash the module, and keep Buchla's own 30.1.

## Where to go next

- [Panel reference](02-panel-reference.md) lists what is known of the controls.
- [CV inputs, notes and calibration](03-cv-notes-and-calibration.md) covers pitch conversion and the gain calibration.
- [Presets, backup and the bus](04-presets-and-bus.md) covers Remote Enable and preset commands.
