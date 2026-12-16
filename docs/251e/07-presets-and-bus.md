# Presets, backup and the bus

## Presets

The 251e stores **30 presets**, in slots 0 to 29. A preset holds the whole state of the module: the stages, tempo, init delay, direction and clock mode of all four sequencers, and the master clock multiplier and depth settings. All 30 presets live together in one area of the module's flash memory.

- **SAVE** writes the working settings to a slot.
- **RECALL** loads a slot into the working settings.

On the 200e bus these are commands from a preset manager (for example a 225e, a Xenomorpher or Bus Buccaneer). A SAVE or RECALL with a slot number of 30 or more is ignored. *New in 30.7C1.*

To store or retrieve presets, the **remote enable** light must be on and a 225e or 206e preset manager must be in the system. The firmware agrees: preset commands from the bus are accepted only when Remote Enable is on. The panel has no other SAVE or RECALL, apart from the Remote Enable tap below.

### Saving no longer pauses the sequencers

In Buchla's 30.7, SAVE stopped all four sequencers for about 40 ms (about 48 ms for slots 9, 18 and 27) and left them permanently late by that amount. In 30.7C3 and later, SAVE does not stop the sequencers. An edge that falls inside a flash write is at most about 4 ms late, and then the sequence is back on its grid. *New in 30.7C3.*

> [!IMPORTANT]
> **Needs verification:** this has not been measured on a module. It assumes the processor's cycle counter keeps running during the flash write; if not, SAVE behaves as in 30.7C2 and pauses the sequencers. Check by listening to a running sequence during a SAVE.

> [!WARNING]
> A power loss during a SAVE can corrupt presets or make the module reformat its preset bank. Keep a backup of your presets.

### After a recall

When a preset is recalled or restored from outside while the panel is in stage-edit mode, the displays now show the stage you were editing. Before, they showed stage 1 of the new preset. *New in 30.7C1.*

## Remote Enable

The **Remote Enable** button and the bus commands for Remote Enable and disable control one setting. When it is on, the module accepts preset commands from the bus: RECALL, SAVE, Copy, Exchange, card BACKUP and card RESTORE. When it is off, those commands are ignored. Queries (for example for the version) are answered either way.

- **Hold** Remote Enable for about one second: the module announces its version on the bus.
- **Tap** Remote Enable:
  - Once a preset manager has polled the module, a tap turns Remote Enable on or off.
  - If no preset manager has polled the module, a tap **saves the current settings to preset slot 0**. This is Buchla's behaviour, documented in Buchla's 200e guide, and is unchanged.

The **remote enable** light shows whether Remote Enable is on once a preset manager has polled the module. Before the first poll, the firmware uses the same light to show that the preset has been edited since the last recall or save.

> [!IMPORTANT]
> **Needs verification:** the two meanings of the remote enable light: lit after an edit before any poll, and lit for Remote Enable after the first poll.

> [!WARNING]
> Tapping Remote Enable with no preset manager attached overwrites preset slot 0.

## BACKUP and RESTORE

A preset manager can BACKUP the module's presets to a card and RESTORE them.

> [!WARNING]
> **Take the 251e out of Remote Enable before a card BACKUP.** With Remote Enable on, a BACKUP writes the module's whole preset bank, about 63 KB, to the card from the starting address the manager supplies, with the address wrapping. That can overwrite the backups of other modules. The module also stops responding on the bus for about six seconds. Out of Remote Enable, the module skips the work, but still reports the backup as complete, so the manager cannot tell the difference.

BACKUP, RESTORE and SAVE can drop panel events while they run.

## Copy and Exchange safety notice

> [!WARNING]
> **Notice (2026-12-04): bus Copy/Exchange commands can damage flash.** The 200e bus preset commands Copy (0x07) and Exchange (0x08) carry slot numbers that stock Buchla firmware never range-checks. A corrupted bus frame, for example one cut short by bus noise or a misbehaving device, can be read as one of these commands by every module that has Remote enabled. On a 251e running stock 30.7 or 30.7C3, it can rewrite flash beyond the preset bank, including the page that holds a stored CV calibration record, or loop for ever rewriting flash. 30.7C6 range-checks the slot numbers.

In 30.7C6 a Copy or Exchange is carried out only if the last slot is 29 or less, the first slot is not after the last, and the destination range ends at slot 29 or before. Anything else is ignored: nothing is written, and there is no error reply. Copy and Exchange inside the bank do what they did before. *New in 30.7C6.*

On a module, an in-range copy and an in-range exchange gave the correct result, and an out-of-range destination 30, destination 72 and end slot 255 were ignored with nothing written.

> [!WARNING]
> Do not send an out-of-range Copy or Exchange to a module that is not running 30.7C6.

An upward Copy that overlaps itself inside the bank (for example slots 0 to 5 to slots 2 to 7) still copies the first slots over the later ones before they are read. This is not fixed.

For other modules without a fixed build, turn Remote off when you are not using bus preset functions, avoid sending bus MIDI on a busy bus, and keep backups.

## Bus messages from the panel

When you change a panel setting, the module sends a short "parameter edited" message on the bus. This is what makes a preset manager show the preset as edited. Its last byte now carries the module's own bus address; the notes say the preset manager does not read it. *New in 30.7C1.*

## Damaged bus frames

In 30.7C6 the module acts on a bus frame only if at least 4 bytes arrived and the frame's own length byte matches the number received. An empty or cut-off frame no longer repeats the previous command. *New in 30.7C6.* The filter is not complete: a few over-long frames of about 21 to 33 bytes can still pass.

Frames from the Xenomorpher, the WPM, Bus Buccaneer and Buchla's preset managers already have the right length. A frame typed by hand whose first byte is not the number of bytes after it is ignored, as are the WPM's short "V2" frames, which a 251e never understood.

A frame that is consistent but too short for its command (for example a RECALL without its slot byte) still takes the missing argument from an older frame.

Several bus transfers still wait for the bus without a time limit, and the hardware watchdog is off. A stuck bus can freeze the panel until power-cycle. Once, on 2026-12-04, the module held the bus data line for about three seconds when queried just after acting on a command; it recovered by itself and the cause is not known.
