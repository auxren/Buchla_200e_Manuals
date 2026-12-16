# Overview

## What the module does

The 250e is a function generator for the Buchla 200e system. It has **16 stages**. Each stage stores:

- two control voltages (voltage 1 and voltage 2), each set with a pot in a row of 16,
- a time, set with a smaller pot in a parallel row of 16, which can also serve as a third control voltage,
- a stage-advance mode (how the module leaves the stage),
- pulse settings (which of the pulse outputs fire when the stage starts),
- an optional loop count, and a jump target.

The module moves through the stages, and its outputs glide, step or quantize from each stage's values to the next. Because the voltages and time are pots, they can be changed at any moment: turn the knob that belongs to the stage and the stored value follows. The panel's edit mode is for what the pots cannot say: ranges, quantizing, external-input selection, pulses, advance modes, loops and jumps.

> [!IMPORTANT]
> **Diagram needed:** a labelled drawing of the 250e front panel, with the three pot rows, the stage display, the centre knob, the edit-mode switches, the pulse and stage-select sections, and the jacks named as on the panel.

> [!NOTE]
> Buchla's name for the module in its guide is "250e Arbitrary Function Generator". The community releases and this manual use "Dual Arbitrary Function Generator". The firmware keeps three levels per stage (two voltages and a time), which is what the guide describes.

## Three outputs, three pulses

The firmware drives three analogue output channels and three pulse output channels. Which analogue jack carries which of the two voltages and the time voltage follows the panel legends. The pulse outputs are described in [Pulse outputs](06-pulse-outputs.md).

## Ways to move between stages

The module has several schemes for choosing the next stage:

- **Stage modes** per stage: pulse, advance, sustain, enable and stop. See [Stage advance, loops and jumps](04-stage-advance-and-loops.md).
- **Loops and jumps** set up in edit mode. Loop counters can be nested to any depth.
- **CV stage select**, where an incoming voltage chooses the stage, either continuously or sampled by a strobe pulse. See [CV stage select](07-cv-stage-select.md).
- **MIDI clock** from a 225e, which can time stages in note values. See [Time and MIDI clock](05-time-and-midi-clock.md).

## Presets

The module holds 30 presets, recalled by a preset manager over the 200e bus. See [Presets, backup and the bus](08-presets-and-bus.md).

## Community firmware versus stock

The 250e is built on Buchla's 30.6b1 beta. The community builds change two things, and nothing else. Everything else is byte-for-byte Buchla's.

| Build | What it adds |
|---|---|
| 30.6C1 | The encoder is read often enough that fast turns no longer skip steps or run backwards. |
| 30.6C2 | The bus Copy and Exchange commands are range-checked, so a damaged bus frame can no longer make the module write over its own startup code. |

Sound, presets, the preset format and the bus protocol are unchanged. See [Firmware and updates](09-firmware-and-updates.md).

> [!WARNING]
> Neither build has been run on a real module yet. See [Known issues](10-known-issues.md#how-much-has-been-tested).
