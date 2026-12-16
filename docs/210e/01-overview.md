# Overview

The 210e directs eight control voltages and eight audio signals. The two sections are completely independent: nothing you do in one changes the other.

The module began as a way to store and recall patch routings and grew extra abilities. It is a digitally controlled crosspoint matrix, so a connection is a setting you can change, save in a preset and recall, rather than a cable.

## The two sections

| Section | Inputs | Outputs | What a connection does |
|---|---|---|---|
| Control voltage | 8 | 5 | Passes an input to an output at a level you set. |
| Audio signal | 8 | 5 | Passes an input to an output at an amplitude you set. |

Each output can listen to one input or to several. When several inputs reach one output, the output is the sum of the scaled inputs. In the audio section this makes the 210e a matrix mixer: every output can respond to many inputs, and every connection is scaled on its own.

## Typical uses

- **Patch-cord emulation.** Pick one input for an output and set the level to full (control voltage) or unity (audio). The output then follows that input.
- **Mixing and attenuating.** Connect several inputs to one output at different levels.
- **Stored patches.** Routings and levels can be saved and recalled by a 225e or 206e preset manager, so a whole routing changes with one recall. See [Presets, Remote Enable and the bus](06-presets-and-bus.md).
- **Auditioning.** The Solo switch lets you hear or see the effect of one input alone. See [Solo and the coefficient display](05-solo-and-display.md).

## How to read this manual

Start with the [panel reference](02-panel-reference.md). The two routing chapters follow the same pattern: choose an input and an output with the select switches, then set the level with the knob.

> [!IMPORTANT]
> **Diagram needed:** a drawing of the 210e front panel with the upper (audio) and lower (control voltage) select switches, the two level knobs, the Solo switch, the Remote switch and the LED display labelled.
