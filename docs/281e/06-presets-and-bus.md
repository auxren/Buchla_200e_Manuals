# Presets, backup and the bus

## How presets work

The 281e's settings (modes, curve shapes and the other panel state) can be stored and recalled with a 225e or 206e preset manager. The module keeps up to **30 presets** in its own flash memory, in slots 0 to 29. Each of the two processors keeps its own set. A preset manager recalls a number on all remote-enabled modules at once, so the 281e takes part in a system-wide preset like any other module.

- **RECALL** loads a slot into the working settings.
- **SAVE** writes the working settings to a slot.

The guide says the OR levels are not stored as part of a preset. *Guide only.*

> [!IMPORTANT]
> **Needs verification:** exactly which settings a 281e preset holds. The release notes confirm that the mode and, from 30.6C3, the curve shape are stored. They do not say whether the knob positions are.

> [!NOTE]
> Buchla's guide says that on some modules a knob that no longer matches a recalled value is brought into agreement gradually when you turn it (a "knob catcher"), and that on others nothing happens until you reach the stored value. It does not say which applies to the 281e, and the release notes do not mention it. Switch states always show their true state on the lights.

## Remote Enable

The **Remote Enable** button connects the module to the preset manager and the internal bus. A lit red light means it is connected. The module only acts on bus preset commands (RECALL, SAVE, Copy, Exchange, BACKUP, RESTORE) when it is. After a power-up the 281e answers BACKUP only with Remote Enabled.

Leaving a module out of Remote Enable means that it does not take part in stores and recalls. This is a useful way to make variations of a preset. Take it out of Remote Enable and its settings stay as you left them.

> [!WARNING]
> Until a preset manager has polled the module since power-up, holding a quadrature button for about a third of a second saves the panel into the current preset. This is Buchla's behaviour, unchanged.

## Reading the version

With a preset manager running on the bus, hold a pair's **quadrature button** for about two seconds. That processor announces its version, and the preset manager shows it. Do this once for each pair; the two processors report separately. With 30.6C4 both read **30.6C4**.

On Buchla's preset manager the display reads like "module 281 A1" or "module 281 A2", followed by the version, when the device select switches are set to A. *Guide only.*

> [!NOTE]
> Buchla's guide says other modules show their version when you hold Remote Enable, and that the 281e is an exception: use the quadrature switches. The firmware agrees. A hold of Remote Enable is not the version gesture on this module.

Read versions only with the preset manager running. Without it, a hold of a third of a second saves the panel instead.

## Bus notes

Besides presets, the module listens for note on, note off and sustain controller messages on the bus, one bus channel per section from top to bottom (A to D). They work like pulse inputs. See [Generators and modes](03-generators-and-modes.md#notes-from-the-bus).

In the community tests, 1,669 of 1,669 bus notes spread over all four channels gave exactly one envelope each with 30.6C4. In earlier tests of 30.6C1, about 31 000 notes were sent; see [Known issues](08-known-issues.md#missed-notes-in-sustained-mode).

## BACKUP and RESTORE

A preset manager can BACKUP the presets of both processors to a card and RESTORE them. A backup is the simplest way to keep your settings before updating firmware.

On the test module a BACKUP followed by a RESTORE of both processors, read back with a second BACKUP, came back byte-identical. *Tested with 30.6C4.*

- Take a BACKUP before changing firmware if you want a copy. Loading firmware does not change the presets, but a copy is cheap.
- A backup that contains LOG or EXP shapes should only be restored into 30.6C3 or 30.6C4.
- If the bus is held during a BACKUP or RESTORE, 30.6C4 stops it cleanly but still sends the usual "done" message. RESTORE stops before the preset it could not read; BACKUP keeps the presets done so far. Check the result if the bus misbehaved.

## Copy and Exchange safety notice

> [!WARNING]
> **Notice (2026-12-04): bus Copy/Exchange commands can damage flash.** The 200e bus preset commands Copy (0x07) and Exchange (0x08) carry slot numbers that Buchla's firmware never range-checks. A corrupted bus frame can be read as one of these commands by every module with Remote enabled. On the 281e stock firmware this can scramble the preset bank or make the module erase and rewrite its flash in a loop until it is powered off. The community builds 30.6C1, 30.6C3 and 30.6C4 check the slot numbers.

*New in 30.6C1.* A Copy or Exchange is carried out only if the whole range, source and destination, lies inside the 30 slots. Anything else is ignored: nothing is written, and there is no error reply. Copy and Exchange inside the bank do what they did before. The same check applies to RECALL and SAVE: a slot beyond the 30 changes nothing and later presets still work. In 30.6 one out-of-range RECALL or SAVE locked out every later preset change until power-off.

> [!IMPORTANT]
> **Needs verification:** these range checks were tested in the lab and have not been sent to a module. Do not send an out-of-range Copy or Exchange to a module that is not running a build with the check.

For a module without a fixed build, turn Remote off when you are not using bus preset functions and keep backups.

## Damaged bus frames and held buses

*New in 30.6C1.* A bus message cut short, for example when two devices talk at once, used to leave part of itself in the module's receive queue. The next message was then read out of step, and with a few percent of messages cut short about half of the intact messages that followed could be lost. This showed as missed envelopes or the wrong note, and lost preset changes. Now an incomplete message is dropped whole. A note or preset change whose own message was cut is still lost.

*New in 30.6C4.* In Buchla's firmware the module waited for the bus with no time limit when it was sending. If another device held the bus, the module stopped playing. It now gives up after about a quarter of a second, drops that one message and carries on. A message that is refused or keeps colliding is tried 9 times and then dropped. A preset manager that misses a reply asks again.

A RECALL or SAVE still makes the module deaf to the bus for a moment, and messages queued behind it are dropped. This is unchanged from Buchla's firmware.
