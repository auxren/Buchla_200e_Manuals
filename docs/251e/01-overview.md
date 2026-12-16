# Overview

## What the module does

The 251e is a sequencer for the Buchla 200e system. It contains **four sequencers**, numbered 1 to 4. Each one steps through a sequence of **50 stages**. When a stage starts, the sequencer:

- sets its control voltage (CV) output to the voltage stored in that stage,
- optionally fires its pulse output, and
- stays on that stage for the stage's interval (a note value such as a quarter note or a sixteenth), then moves on.

Each sequencer has its own CV output and its own pulse output, and its own tempo, so the four can run at different speeds. A sequencer can also start another one (see [sync-next](04-tempo-and-sync.md#sync-next)), and a sequencer can be stepped or steered from outside by CV and gate inputs (see [CV control](06-cv-control.md)).

The panel has ten two-digit displays, a set of LEDs, 21 buttons, six rotary encoder knobs and three pots. See the [panel reference](02-panel-reference.md).

> [!IMPORTANT]
> **Diagram needed:** a labelled drawing of the 251e front panel, with the four sequencer sections, displays, knobs, buttons and jacks named as on the panel.

## The four sequencers

Each sequencer has its own CV output and pulse output, and its own "start" and "stop" inputs.

Each sequencer stores its own set of 50 stages, its own tempo, init delay, direction and clock mode. A separate editing section sets the parameters of the selected sequence. The sequence can keep playing while you edit a stage, or the edit section can track the sequencer and show its parameters in real time (editing is then disabled).

> [!NOTE]
> Buchla's 200e User's Guide says each sequencer has 99 stages. The firmware stores 50 per sequence, so this manual uses 50.

## Stages

Stages are counted 0 to 49 on the panel. Firmware 30.7C6.1 (experimental) can show them as 1 to 50 instead. See [Firmware and updates](09-firmware-and-updates.md#experimental-stage-numbering-307c61).

## Presets

The module keeps 30 presets (slots 0 to 29). A preset holds the settings of all four sequencers. See [Presets, backup and the bus](07-presets-and-bus.md).

## Community firmware versus stock

This firmware is Buchla's own 251E firmware **30.7** (the 2019-06-04 download) with community fixes added. Everything that is not listed as a fix is identical to Buchla's 30.7, byte for byte. The module reports its version as **30.7C6**: Buchla's version number, then `C` for community build, then a revision number.

What the community builds changed, in terms of what you notice:

| Area | Change | Since |
|---|---|---|
| Knobs | Fast turns no longer skip steps; turning two knobs together no longer loses steps; worn knobs count in the right direction; the first click after power-up is no longer missed | *New in 30.7C1; knob reading reworked in 30.7C2.* |
| Zero-interval stages | A sequence with every stage set to zero interval no longer freezes the module | *New in 30.7C1.* |
| Panel redraw | After a preset is recalled or restored from outside, the panel shows the stage you are editing | *New in 30.7C1.* |
| Tempo | Two sequencers at different tempos stay together; tempo no longer runs about 0.7 % fast | *New in 30.7C3.* |
| Pulses | Pressing the pulse button during play no longer disturbs timing; the "trans" pulse is longer and reliable | *New in 30.7C3.* |
| Loops | Loops nest properly; START resets loop counts; a cleared loop-begin no longer leaves a hidden loop | *New in 30.7C3.* |
| CV stage select | The selected stage no longer flickers at a stage boundary | *New in 30.7C3.* |
| SAVE | Saving a preset no longer stops the sequencers for about 40 ms | *New in 30.7C3.* |
| Calibration | Support for a Xenomorpher to calibrate the four CV outputs | *New in 30.7C3.* |
| Bus safety | Out-of-range Copy/Exchange commands are ignored; a ring of sync-next stages no longer freezes the module; cut-off bus frames no longer repeat the last command | *New in 30.7C6.* |

The full list is in the release notes, linked from [Firmware and updates](09-firmware-and-updates.md).

## Status of this firmware

30.7C6 is a **release candidate**. It has been loaded on one module. Normal play, preset RECALL and SAVE, the sync-next ring fix and the Copy/Exchange range check were checked on that module. Much of the rest (most of the sequencer fixes, the calibration functions) has been checked only in an emulator. See [Known issues](10-known-issues.md).

> [!WARNING]
> Back up your presets before loading any firmware, and never program the module's chip directly with a debug adapter. See [Firmware and updates](09-firmware-and-updates.md).
