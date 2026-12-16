# Overview

## What the 252e is

A conventional sequencer plays a list of steps. The 252e plays **rings**. Each ring is a circle of **cells**, and the ring display in the middle of the panel shows them. A play cursor travels around a ring, and as it reaches each cell the module performs whatever is stored there: pulses, control voltages, or both.

Cells resemble the stages of a step sequencer, but nothing ties a pulse to a CV. A cell can hold pulses and no CVs, CVs and no pulses, or both. You decide what the outputs mean.

| Part | Count | Notes |
|---|---|---|
| Rings | 11 | Concentric. Each has its own number of cells. |
| Clocks | 3 | A master clock plus two more. Each is assigned to one ring at a time. |
| Pulse outputs | 4 | Red, green, blue and a cell subdivide output. |
| CV outputs | 6 | Shared by all rings. |

> [!NOTE]
> The three pulse colours (red, green, blue) are a way of labelling data in the ring display and in the editing controls. The guide stresses that they carry no fixed musical meaning, although a red pulse, a green pulse and a blue pulse are natural triggers for three voices.

## The five areas of the panel

Buchla's guide divides the panel, roughly clockwise from the top right, into five areas:

1. CV output and editing.
2. Display layer selection.
3. Clock assignment and synchronisation.
4. Cell selection and Euclidean pattern generation.
5. Pulse editing and output.

The [panel reference](02-panel-reference.md) lists the controls of each.

## Quick start

1. The default preset has the master clock assigned to the **4-beat ring**, with a single red pulse in cell 1, a green pulse in cell 2 and a blue pulse in cell 3.
2. Press **play/stop**. The play cursor steps around the ring at 120 BPM, and the LEDs in the PULSE OUTPUTS section show the pulses being performed.
3. Turn the **MASTER BPM** knob. The tempo value on the segmented display blinks, showing that it differs from the running tempo. Press the knob down to apply it; the blinking stops.
4. A ring plays only while a clock is assigned to it. An unblinking yellow ring-number LED shows a ring's current clock. To move the master clock to another ring, turn the **assign** knob until the blinking LED sits on the ring you want, then press the **assign** button. The LED blinks faster, and the change takes effect the next time the current ring arrives at cell 1. See [Rings, clocks and sync](03-rings-clocks-and-sync.md).

> [!NOTE]
> Power-up always loads preset 1 in Buchla's 30.2 and in the community builds, so the quick-start state above is what you get only if preset 1 holds the factory default pattern. See [Presets, backup and the bus](07-presets-and-bus.md).

## How this manual is organised

- [Rings, clocks and sync](03-rings-clocks-and-sync.md): which ring plays, at what tempo, and how rings line up.
- [Editing cells and pulses](04-editing-cells-and-pulses.md): placing pulses, copy, paste, clear and the display layers.
- [Euclidean rhythms and randomize](05-euclidean-and-randomize.md): filling a ring quickly.
- [CV editing and MIDI capture](06-cv-and-midi-capture.md): assigning voltages, including by playing notes.
- [Presets, backup and the bus](07-presets-and-bus.md): saving, recalling and backing up.
- [Firmware and updates](08-firmware-and-updates.md) and [Known issues](09-known-issues.md).

## What the firmware evidence covers

The firmware-side documentation for the 252e is thin: a study of how the module reads its knobs and buttons, and the release notes of the community builds. Almost everything the guide says about rings, cells and clocks is therefore recorded as "guide only" in the maintainer file. Where a statement here comes only from the guide, it describes what Buchla documents, not something tested on a module.
