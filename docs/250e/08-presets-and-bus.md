# Presets, backup and the bus

## Presets

Like every 200e module, the 250e keeps its preset data in its own memory. A preset manager (a 225e or 206e, or other bus device) tells the modules to store or recall a preset number. The 200e system holds up to **30 presets**, in slots 0 to 29, and every module with Remote Enable on responds to the same number, so a recall sets the whole system.

- A **store** reads the module's current panel settings into the chosen slot.
- A **recall** restores the settings stored in the slot.

To use presets the **Remote Enable** light must be on. A module with Remote Enable off does not store or recall. This is useful when building variations of one preset, because you can leave a module out of a store or recall.

## Knob catching

A recalled value is the module's underlying (virtual) value, which can differ from where a pot is turned. Turn the pot and the underlying value moves faster or slower than usual, in the direction you turned, until it matches the pot. *Guide, pages 9 and following.* On the 250e the firmware confirms the effect: a pot that no longer matches its stored value is rescaled proportionally, in the direction you turn it, rather than jumping. Switches simply take the stored setting, and their LEDs show their true state.

## Remote Enable

The **Remote Enable** button and the bus commands for remote enable and disable control a single setting. With it off, the preset manager's store and recall commands, and card BACKUP and RESTORE, are ignored by the module.

- **Hold** Remote Enable for a moment to make the module announce its firmware version on the preset manager's display. Buchla's guide describes this for most modules as a sustained press. The community install notes say to hold for half a second with a preset manager polling.
- **Tap** Remote Enable to switch it on or off.

> [!IMPORTANT]
> **Needs verification:** how long a hold must be. The firmware analysis finds a long-press timer of about 1.6 s on one button, but it is not established that this is the Remote Enable button. Also what a tap does, and whether a tap with no preset manager attached does anything beyond switching the light: the guide and the firmware notes are silent for the 250e.

## Copy and Exchange safety notice

> [!WARNING]
> **Notice (2026-12-04): bus Copy/Exchange commands can damage flash.** The 200e bus preset commands Copy (0x07) and Exchange (0x08) carry slot numbers that Buchla's firmware, and community build 30.6C1, never range-check. A corrupted bus frame, for example one cut short by bus noise or a misbehaving device, can be read as one of these commands by every module that has Remote Enable on. On a 250e running Buchla's 30.6b1 or 30.6C1 it can write over memory outside the preset bank, including the module's startup code, so that the module may not boot again, or it can loop for ever erasing and rewriting flash until power-off.

In **30.6C2** a Copy or Exchange is carried out only if the last slot is 29 or less, the first slot is not after the last, and the destination range ends at slot 29 or before. Anything else is ignored: nothing is written to flash and the module carries on as if the frame had not arrived. Commands inside the bank behave exactly as before. *New in 30.6C2.*

> [!WARNING]
> Do not send a Copy or Exchange with a last slot of 255, or any out-of-range slot, to a module that is not running 30.6C2.

The check looks at the slot numbers only. A Copy whose destination overlaps its source inside the bank is still accepted. A damaged frame that still looks like a valid in-range Copy or Exchange is still carried out. Turning Remote Enable off when you are not using bus preset functions remains the safest setting.

## BACKUP and RESTORE

A preset manager can BACKUP the module's presets to a card and RESTORE them, as the guide describes. During a card transfer, and during a preset store, the module cannot read its encoder or react to the panel, and a card that stops answering can freeze the module until power-cycle. See [Known issues](10-known-issues.md).

> [!WARNING]
> Take a BACKUP of your presets before any firmware change, and before relying on a recalled setup you cannot rebuild. The firmware update leaves the preset bank alone, but a backup is cheap.

## Module ID

The guide explains the module ID that the preset manager uses to tell apart several modules of one type. The guide says the ID is set on DIP switches on the back of modules that have one; the firmware work gives no evidence either way for the 250e.

> [!IMPORTANT]
> **Needs verification:** whether the 250e has module-ID DIP switches. A system with two 250e modules needs distinct IDs for backups to a memory card to keep them apart.
