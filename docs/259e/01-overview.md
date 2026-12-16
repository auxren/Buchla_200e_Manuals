# Overview

## What the module does

The 259e contains **two oscillators**.

- The **principal oscillator** is the one you normally listen to. Internally it is a sine wave, but the sine is not the output. Its instantaneous value is used as an address into a stored **transfer table**, and the table's value at that address is what comes out. A table that is a straight line gives you back a sine; a table full of kinks gives you folds and extra harmonics. Two tables, one on the **green** side and one on the **red** side, are read at once and blended.
- The **modulation oscillator** is a second, simpler oscillator. It has its own pitch, three waveforms and a pitch range that reaches down to sub-audio, and it can modulate the principal oscillator's pitch, its **warp** and its **morph**, in any combination.

Four ideas explain most of the sound:

| Idea | What it does |
|---|---|
| **Timbre** | Chooses which transfer table is used on the green side and on the red side. Eight timbres per side. See [Timbres and waveshaping](04-timbres-and-waveshaping.md). |
| **Warp** | How much of the table the sine sweeps over. Low warp stays near the middle of the table (close to a sine); high warp reaches the extremes of the table (folding and added harmonics). |
| **Morph** | The blend between the green and red tables. |
| **Modulation** | The modulation oscillator can push pitch, warp and morph. |

The module has CV inputs for the principal pitch, the modulation pitch, morph, warp and the FM index, each with an attenuating or attenuverting knob. See the [panel reference](02-panel-reference.md).

> [!IMPORTANT]
> **Diagram needed:** a labelled drawing of the 259e front panel, with every knob, button, LED and jack named as printed on the panel. Buchla's guide has no panel drawing for this module.

## The memory bank timbres

Three of the eight timbres on each side, called **a, b and c** in Buchla's guide, are not tables at all. They scan the module's own program memory as if it were a table, which sounds like structured digital noise with frequent silences. While one is selected, the FM knobs and FM inputs on that side become scanning controls instead. See [Timbres and waveshaping](04-timbres-and-waveshaping.md#the-memory-bank-timbres-a-b-and-c).

## Presets

The module stores **30 presets** in its own memory. A preset holds every knob value and every mode setting. Presets are stored and recalled by a preset manager (such as a 225e or 206e) or from the bus, with Remote Enable on. See [Presets, Remote Enable and the bus](06-presets-and-bus.md).

## Community firmware versus stock

This firmware is Buchla's own 259E firmware **31.2** (dated 11/26/2024) with community changes added. The module reports its version as **31.2C9**: Buchla's version number, then `C` for community build, then a revision number. The builds 31.2C4 to 31.2C8 were internal and never published, so the published numbering goes from C3 to C9.

What the community builds changed, in terms of what you notice:

| Area | Change | Since |
|---|---|---|
| Panel and bus hangs | The panel can no longer freeze for good when a preset manager stops answering; every bus wait has a time limit | *New in 31.2C1.* |
| Knob edits | A knob edit can no longer reach the sound half-updated (a blip, or a small permanent offset) | *New in 31.2C1.* |
| Audio | A bus message can no longer delay the audio engine and repeat a sample | *New in 31.2C1.* |
| Buttons | Short taps are no longer lost | *New in 31.2C1.* |
| Original tables | Hold TIMBRE at power-up for the six original 259e tables in place of the memory bank timbres | *New in 31.2C2.* |
| Remembered choice | The Twisted or Original choice survives power cycles | *New in 31.2C3.* |
| Bus safety | Cut-short bus frames are dropped cleanly; RECALL, SAVE, Copy and Exchange with slot numbers outside the 30-slot bank are ignored | *New in 31.2C9.* |
| Timbre scan mode | MORPH scans timbres 1 to 5 instead of blending; entered by holding MOD TYPE and TIMBRE | *New in 31.2C9.* |
| Pitch calibration | The module can hold a stored gain and offset for each pitch input, written over the bus by a measuring program | *New in 31.2C9.* |
| Custom tables | Two user table slots and a map that lets timbres play any factory or user table | *New in 31.2C9.* |

The full list is in the release notes, linked from [Firmware and updates](09-firmware-and-updates.md).

## Status of this firmware

31.2C9 is a **release candidate**. It was loaded on one module on 2026-12-04 and 2026-12-05. Normal play, the stored calibration and presets, many hours of bus MIDI with frames cut short, and the new timbre scan gesture were checked on that module. The range checks on Copy and Exchange, the custom-table commands and parts of the calibration commands were checked only in an emulator. It has not had an independent review. See [Known issues](10-known-issues.md).

> [!WARNING]
> Back up your presets before loading any firmware, and never program the module's chip directly with a debug adapter. See [Firmware and updates](09-firmware-and-updates.md).
