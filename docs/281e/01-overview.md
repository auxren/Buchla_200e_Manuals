# Overview

## What the module does

The 281e has four function generators, organised as two pairs. The top pair is A and B and the bottom pair is C and D. Everything the guide says about the top pair applies to the bottom pair too.

Each generator turns a trigger into a voltage that rises to 10 V and falls back to zero. The rise is the **attack** and the fall is the **decay**. The time of each is set by a knob plus a control voltage. At the end of the decay the generator also sends a pulse from its pulse output, so one generator can trigger another or restart itself.

A generator can be used on its own (see [Generators and modes](03-generators-and-modes.md)) or linked with its partner in the pair to run in tandem (see [Quadrature mode](04-quadrature-mode.md)).

## Two processors

The module contains two processors, one for each pair. This matters in three places:

- **Firmware loading.** Each processor is loaded separately, using that pair's quadrature button. See [Firmware and updates](07-firmware-and-updates.md#a-281e-needs-two-loads).
- **Version reading.** Each processor reports its own version.
- **Presets.** Each processor keeps its own presets, and a bus backup covers both.

## What the community firmware adds

| Build | Adds |
|---|---|
| 30.6C1 | Five fixes: cut-short bus messages, out-of-range RECALL/SAVE, bus Copy/Exchange range check, lost button presses, jumps in attack and decay time |
| 30.6C3 | LIN, LOG and EXP curve shapes per generator, shown on the mode light; cleaner panel light updates |
| 30.6C4 | No freeze when another device holds the bus, a power-up self-check, a card image that shows an incomplete load |

Everything not listed is Buchla's 30.6. See [Firmware and updates](07-firmware-and-updates.md) for the full history and the rollback caveat.

## Not the 281h

The 281h is half of a 281e and runs different firmware (Buchla's 30.6b). The community builds in this manual are not for it.

## Where to start

- To use the module: [Panel reference](02-panel-reference.md), then [Generators and modes](03-generators-and-modes.md).
- To get analog-style or snappy envelopes: [Curve shapes](05-curve-shapes.md).
- To store settings: [Presets, backup and the bus](06-presets-and-bus.md).
- To update: [Firmware and updates](07-firmware-and-updates.md).
