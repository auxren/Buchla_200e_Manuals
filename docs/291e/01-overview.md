# Overview

## What the module does

The 291e is a filter bank for the Buchla 200e system. It has **three filters**, called nodes. For each node you set:

- **amplitude**, how loud that node is in the summed output (it has no effect on a node's own output),
- **bandwidth**, and
- **centre frequency**.

All three of these can be modulated by signals patched into the modulation inputs. A switch chooses among seven combinations of modulation types, and a rotary encoder sets the modulation depth.

The nodes can be used independently or in parallel. A solo switch lets you listen to one node at a time while monitoring the summed output, and an expand input lets you add another 291e for three more nodes.

> [!IMPORTANT]
> **Diagram needed:** a labelled drawing of the 291e front panel showing the edit select switch and stage LEDs, the play switch, the node switch, the solo switch, the modulation switch, the rotary encoders, the data wheel, the LCD and the jacks, named as on the panel.

## Stages and morphing

A **stage** is a snapshot of the whole filter: the amplitude, bandwidth, frequency and modulation settings of all three nodes, plus how long the stage lasts and how the module leaves it. You can use from one to eight stages.

**Morphing** means moving through the stages so that each parameter glides continuously from one snapshot to the next. Each parameter can instead be set to jump to its new value. The module can move through its stages in four ways:

- by itself, at a time set for each stage (from 0.01 to 10 seconds),
- under the control of a pulse input,
- under control voltage, where the voltage you apply picks the stage, or
- by a mix of these.

See [Morphing and playing](04-morphing-and-playing.md).

## Editing while it plays

You can edit a stage while the module is playing, so you hear the effect of each change as you make it. See [Editing stages](03-editing-stages.md).

## Presets

The module stores its settings in presets, recalled and saved by a 225e or 206e preset manager over the 200e bus. There are 30 preset slots. See [Presets, backup and the bus](05-presets-and-bus.md).

## Community firmware versus stock

This firmware is Buchla's own 291E firmware **30.1** (the file dated 2019-06-04 on Buchla's download page) with community fixes added. Everything that is not listed as a fix is identical to Buchla's 30.1, byte for byte. The module reports its version as **30.1C2**: Buchla's version number, then `C` for community build, then a revision number.

What the community builds changed, in terms of what you notice:

- **Nothing about the sound, the stages or the panel.** The filters, the morphing, the stage settings and the presets work as in Buchla's 30.1.
- **Five ways to hang the module are closed** (30.1C1): a certain key code, a stuck key-chip line, a full key buffer, a display that does not answer, and a stuck bus. See [Firmware and updates](06-firmware-and-updates.md).
- **Bus Copy and Exchange are range-checked** (30.1C2), so a damaged bus message cannot write over the module's own program or presets. See [Presets, backup and the bus](05-presets-and-bus.md#copy-and-exchange-safety-notice).

> [!WARNING]
> Both community builds are release candidates that have not been run on a real module. See [Known issues](07-known-issues.md#how-much-has-been-tested).
