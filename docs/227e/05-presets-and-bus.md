# Presets, backup and the bus

## Presets

A preset holds the stored settings listed in the [overview](01-overview.md#what-is-stored-and-what-is-not): the blue knobs, the location and swirl settings, the submixer's "in the mix" switch and, from 30.1C2, pan mode. Grey knobs, headphone selection and microphone gain are not stored.

Buchla's guide says a system stores up to 30 presets and that a preset is recalled by sending its number to all modules with Remote Enable on. The 227e keeps its own part of each preset locally, in the module's memory.

The 227e has no preset controls of its own. Presets are stored and recalled by a 225e or 206e preset manager, or by any device that speaks the 200e bus.

### Knob catching

After a recall, a blue knob may sit somewhere other than the stored value. Buchla's guide describes the module's "knob catcher": the sound follows the stored value until you move the knob, which then moves the sound in the direction you turn it until knob and stored value agree. Switches are simpler: the LEDs always show the true state.

> [!IMPORTANT]
> **Needs verification:** the guide notes that some modules use an earlier version of the knob catcher that does nothing until you reach the stored value. Which behaviour the 227e uses is not established from the firmware evidence.

## Remote Enable

The **Remote Enable** switch connects the module to, or disconnects it from, the central library function. When the LED is lit, the module takes part in the preset manager's store, recall, copy, exchange, backup and restore. Turn it off to leave this module out of a store or recall, which is useful when you are making variations of one preset.

- **Hold** Remote Enable for a couple of seconds: the preset manager shows the module's firmware version.
- **Tap** it to turn the connection on or off.

> [!WARNING]
> With a firmware-load device still serving the card and no preset manager attached, a Remote Enable press on the 227e acted as a preset SAVE that overwrote slot 0, the preset loaded at power-up, with the current panel settings. This happened once on the one module that has been loaded. Stop serving the card before pressing Remote Enable again.

> [!IMPORTANT]
> **Needs verification:** whether a plain Remote Enable tap with no preset manager present always saves to slot 0 on the 227e, as the 251e does. The 227e release notes mention it only in the update context.

## Pan mode in presets

*New in 30.1C2.* Pan mode is saved by a preset store and comes back on recall, as seen on one module. It is also part of backup and restore.

> [!WARNING]
> A preset that stores pan mode, given to Buchla's 30.1 or to 30.1C1, plays as swirl, and its swirl button cannot switch it off until you recall a preset without pan. Before going back to older firmware, take every input out of pan mode and re-store the presets you want to keep.

## Backup and restore

A preset manager can back up the module's presets to a card and restore them. Take a backup before any firmware update. Put the 227e in Remote Enable first; a backup that comes back empty has failed.

*Changed in 30.1C2.* If a card read fails during a restore, the module retries each read up to four times and then stops without writing that slot or any later one. Buchla's 30.1 wrote the buffer's stale contents instead, for example the previous slot's data into slot 0.

> [!WARNING]
> After an aborted restore the module still sends its normal completion reply, so the preset manager cannot tell. Always read the bank back after a restore.

## Copy and Exchange safety notice

> [!WARNING]
> **Notice (2026-12-04): bus Copy/Exchange commands can damage flash.** The 200e bus preset commands Copy (0x07) and Exchange (0x08) carry slot numbers that stock Buchla firmware never range-checks. A corrupted bus frame can be read as one of these commands by every module that has Remote enabled, and on modules without a fixed build it can rewrite presets outside the bank, overwrite calibration data, or loop forever. The 227e 30.1C2 already has the check. See the [community firmware repository README](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/README.md).

In 30.1C2 the block-move (0x07) and exchange (0x08) commands refuse out-of-range slot numbers and write nothing. In-range moves behave as before. A block move whose destination overlaps the source above it still repeats data, as in Buchla's 30.1.

> [!IMPORTANT]
> **Needs verification:** the range check and the restore fix were checked in an emulator of the firmware only, not on a module.

For other modules without a fixed build, turn Remote off when you are not using bus preset functions and keep backups.

## Bus waits

Some bus transfers wait with no time limit, as in Buchla's 30.1. A fault on the bus can still hang the module until a power cycle.
