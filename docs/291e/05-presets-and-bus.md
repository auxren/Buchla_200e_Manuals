# Presets, backup and the bus

## Presets

The 291e stores **30 presets**, in slots 0 to 29. A preset holds the module's whole state: the settings of all stages. The module keeps them in its own memory. The guide says the module's settings can be stored and retrieved with a 225e or 206e preset manager.

On the 200e bus, a preset manager (a 225e or 206e, or a Xenomorpher or Bus Buccaneer) sends:

- **Recall**, which loads a slot into the working settings.
- **Save**, which writes the working settings into a slot.

The module has no panel buttons for these, apart from the Remote Enable tap described below.

Changes you make on the panel after a save do not alter the stored preset until you save again.

### Recalled settings and the panel

Buchla's guide notes that a knob cannot show the recalled (virtual) value. After a recall, the sound follows the recalled value, and when you move a knob the virtual value moves in the direction of the knob until it catches up with the knob's actual position. The guide says that some modules use an earlier "knob catcher" that does nothing until you reach the stored value. Switches are simpler: the LEDs show their true state.

> [!IMPORTANT]
> **Needs verification:** which version of the knob catcher the 291e uses. The firmware notes do not say.

## Remote Enable

The module takes bus preset commands only when it is **remote enabled**. With Remote Enable off, you can choose to leave this module out of a preset recall or store, which is useful for making variations of one preset. A preset manager can set or clear Remote Enable on all modules at once.

On most modules, a **sustained press of the Remote Enable switch** shows the module's software version, and its module ID where it has one, on the preset manager's display. The same switch is used to put the module in firmware-loading mode during an update.

> [!IMPORTANT]
> **Needs verification:** the guide has no panel description for the 291e, so confirm that the 291e uses the Remote Enable switch for this, and where it is. The behaviour of a tap (turning Remote Enable on or off, or saving to slot 0 when no preset manager is present, as on some other modules) is not documented for the 291e. Do not tap the switch with no preset manager attached unless you have backed up your presets.

## The module ID

If the module has one, it is set by DIP switches on the back. Modules of the same kind in one system need different IDs to be told apart on the bus and on memory cards; this matters if you add a second 291e as an expander. Contact Buchla for instructions on changing it. See the guide pages on the module ID for details.

## BACKUP and RESTORE

A preset manager can **back up** the whole system to a memory card, including the presets of this module, and restore it. The guide gives three reasons to do so: to recover from theft or damage, to save the contents before reprogramming a module, and to share a module's contents with a friend whose module has the same ID.

> [!WARNING]
> Make a backup before you reprogram the module. The firmware update should not touch the preset bank, but a failed or interrupted update can leave a module needing a reload.

## Copy and Exchange safety notice

> [!WARNING]
> **Notice (2026-12-04): bus Copy/Exchange commands can damage flash.** The 200e bus preset commands Copy (0x07) and Exchange (0x08) carry slot numbers that Buchla's firmware never range-checks. A corrupted bus frame can be read as one of these commands by every module that has Remote enabled. On a 291e running stock 30.1 or 30.1C1, that can write over memory outside the preset bank, including the module's startup code, so it might not boot again, or loop for ever erasing and rewriting flash.

In 30.1C2 a Copy or Exchange is carried out only if the last slot is 29 or less, the first slot is not after the last, and the destination range ends at slot 29 or before. Anything else is ignored: nothing is written. Copy and Exchange inside the bank behave as before. *New in 30.1C2.*

> [!WARNING]
> Do not send an out-of-range Copy or Exchange to a module that is not running 30.1C2. In particular, do not send a Copy or Exchange with last slot 255.

Only the slot numbers are checked. A Copy whose destination overlaps its source inside the bank is still accepted, as in Buchla's firmware. A damaged frame that still looks like a valid in-range Copy or Exchange is still carried out. Turning **Remote Enable off** when you are not using bus preset functions remains the safest setting.

This range check was tested in a software emulator with every combination of slot numbers and reviewed independently. It has **not** been run on a real module. See [Known issues](07-known-issues.md#how-much-has-been-tested).
