# 281e Quad Function Generator

The Buchla 281e holds four function generators in two pairs, A and B on the top and C and D on the bottom. Each generator ramps its output up to 10 volts when it is triggered and ramps it back down when the trigger ends, with its own attack and decay times and a pulse output at the end of the decay. A pair can also be linked in quadrature mode, so that two generators play one longer, more complex envelope. This manual covers the module running the community firmware 30.6C4, which is Buchla's 30.6 with bug fixes, selectable LIN, LOG and EXP curve shapes, and bus and load safety changes. It explains how the generators and modes work, how to choose a curve shape, how presets and the bus behave, and how to update the firmware. The 281e is two processors in one module, and each needs its own firmware load.

Applies to firmware **30.6C4**.

> [!NOTE]
> This manual draws on Buchla's 200e User's Guide v1.4 (the 281e section is two pages) checked against the community release notes and what firmware evidence exists. Little of the 281e firmware has been analysed in detail, so many behaviours come from the guide alone. It is not a Buchla publication. Where behaviour could not be confirmed and a reader could be misled, the text is marked **Needs verification**.

> [!WARNING]
> **A 281e needs two firmware loads, one per processor.** The load button is the quadrature button of each pair, not Remote Enable, and you must let go of it once the load has started. See [Firmware and updates](07-firmware-and-updates.md#a-281e-needs-two-loads). Going back to 30.6C1 or Buchla's firmware: set any LOG or EXP shapes back to LIN first, or those presets are misread. See [the rollback caveat](07-firmware-and-updates.md#going-back-set-shapes-to-lin-first).

## Contents

1. [Overview](01-overview.md)
2. [Panel reference](02-panel-reference.md)
3. [Generators and modes](03-generators-and-modes.md)
4. [Quadrature mode](04-quadrature-mode.md)
5. [Curve shapes: LIN, LOG and EXP](05-curve-shapes.md)
6. [Presets, backup and the bus](06-presets-and-bus.md)
7. [Firmware and updates](07-firmware-and-updates.md)
8. [Known issues](08-known-issues.md)
