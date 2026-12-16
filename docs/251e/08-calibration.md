# Calibration

> [!NOTE]
> Calibration is optional. A module with no stored calibration behaves like the plain sequencer-only build. Nothing in normal use needs it.

## What it is

From 30.7C3 on, the module can accept a **calibration record** for its four CV outputs. A Xenomorpher can hold each CV output at a chosen voltage, measure the result, and, if you choose to write it, store one calibration record in the module. If a valid record is present, the module applies it to the four CV outputs.

There is no calibration to perform on the panel. The module takes part only when a Xenomorpher sends it the calibration commands.

## Facts to know

| Topic | Detail |
|---|---|
| How many records | One. |
| Holding an output | A held CV output is released by itself 5 seconds after the last hold command, or at once by a release command. |
| Writing a record | Only by a deliberate action from a Xenomorpher. The module accepts a record only if it is complete, correctly checksummed and made for this module type. A damaged or interrupted write is ignored and the module runs as if it had no record. |
| Pause while saving | The module pauses for a few milliseconds while a record is saved. Do it with the sequencers stopped. |
| Public tools | **No public tool writes a record yet.** |
| Security | The commands have no protection against a deliberate sender. Any device on the bus that sends a valid record for this module type can store it. |

> [!WARNING]
> Do not use the calibration commands on a module whose presets you have not backed up.

## Test status

What has been done on a real module (30.7C3, 2026-10-26):

- After loading, the module answered the calibration status request ("no valid record"), showing the extra flash page for the calibration code was programmed.
- Three measuring-only runs from a Xenomorpher, nothing written. The module held its four CV outputs at set values and the Xenomorpher read them back. In the two logged runs the computed gains agreed within one step and the offsets exactly. The first run, read from a photograph, differed by three steps in the gain of one channel; the cause was not found.
- A held output released by itself after 5 seconds, and an explicit release returned the output within half a second.

> [!IMPORTANT]
> **Needs verification:** nothing has ever been **written** to a real unit with this firmware. Playing with a stored record, the corrected CV values, the endurance of the record page, and whether a record survives a reflash are all untested. Test a write, then power-cycle and reflash to see whether the record remains.

## Where the record lives

The record is kept in a separate area of flash. The firmware update does not write that area. To load the calibration code the update programs one more flash page than Buchla's own update; see [Firmware and updates](09-firmware-and-updates.md).
