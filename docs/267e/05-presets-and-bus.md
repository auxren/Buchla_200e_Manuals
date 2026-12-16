# Presets, backup and the bus

## Presets

The 267e stores **30 presets**, in slots 0 to 29. A preset holds the module's knob settings and the setting of its two mode buttons: ten knob values (the rate and mix knobs of the two random sections, and six more that are added to control voltage inputs) and two mode values. Switch states are shown by the panel LEDs; knobs are recovered as described below.

- **SAVE** writes the working settings to a slot.
- **RECALL** loads a slot into the working settings.

On the 200e bus these are commands from a preset manager such as a 225e, a 206e, a Xenomorpher or Bus Buccaneer. The panel has no other SAVE or RECALL apart from the Remote Enable tap described below.

### Settings and the panel

After a recall, a knob's real position generally differs from the stored value. Buchla's guide explains that the module keeps an internal "virtual" value: when you turn the knob, the virtual value moves toward the knob's position, faster or slower than normal but in the direction you turned, until the two agree. On the 267e the firmware agrees. A knob is taken as moved when it changes a third time within a second, and the stored value then moves toward the knob proportionally. Small knob noise is ignored.

The panel is also ignored at power-up: the first part of a second after power-on is spent reading the knobs, and the module starts from **preset 0**, not from the panel positions.

> [!WARNING]
> After a fresh install the presets are empty. The module then starts from an empty preset 0, so both random sections start fully on the external control voltage, until you turn the mix knobs or recall a preset. The shipped preset bank is zero-filled, so expect the other stored knob values to start at zero too (inferred from the firmware, not observed).

### The mix knobs are recalled with presets

*New in 30.1C1.* In Buchla's 30.1 each random section's external-c.v.-to-random mix knob was saved with a preset, but a recall did not restore it: within about 2 ms the module read the live knob again. In the community builds the mix comes from the preset like the other eight knobs. Two consequences:

- A recalled preset sets the mix, and the knob's position then no longer matches it until you turn the knob.
- At power-up the mix comes from preset 0.

*New in 30.1C1.* The stored mix values are limited to their valid range when read, so a damaged or foreign preset record cannot push the mix out of range. The limit is a mask, not a clamp: a value outside the range wraps.

## Remote Enable

The **Remote Enable** button connects the module to the preset library and disconnects it. A lit LED denotes a connection (Buchla's guide).

- **Press and release.** Toggles Remote Enable. If no preset manager has polled the module, the firmware instead saves the current settings.
- **Hold for several seconds.** The module announces its version, and if a preset manager is polling the bus, the manager shows it. The module announces its version only after a preset manager has polled the bus since power-up.

> [!IMPORTANT]
> **Needs verification:** the exact conditions under which a short press saves rather than toggles. The firmware notes say the release "toggles Remote or saves"; the 251e does the same and saves to slot 0 when no preset manager has polled. Check on a 267e before relying on it, and keep a backup.

With Remote Enable on, the module accepts RECALL, SAVE, Copy, Exchange and card BACKUP/RESTORE from the bus; with it off it ignores them. To leave a module out of a preset recall (for example to vary one patch), turn its Remote Enable off, as Buchla's guide notes for all modules.

> [!NOTE]
> The guide says a short press connects or disconnects the module. The firmware starts a timer on press and acts on release, which is why a longer hold is a different action.

## Module ID

Buchla's guide notes that modules that can appear several times in a system need a module ID so that backups can tell them apart. The 267e is a single-instance module and the guide's 267e page does not mention an ID; the community catalog lists it at bus addresses 18 and 19.

## BACKUP and RESTORE

A preset manager can back up the module's presets to a memory card and restore them. Buchla's guide recommends a full backup before firmware reprogramming, and the community release notes repeat this: **loading new firmware erases the presets.**

> [!WARNING]
> Take a BACKUP before loading firmware. Whether a backup taken before a load can be restored afterwards on this module has not been tested.

## Copy and Exchange safety notice

> [!WARNING]
> **Notice (2026-12-04): bus Copy/Exchange commands can damage flash.** The 200e bus preset commands Copy (0x07) and Exchange (0x08) carry slot numbers that stock Buchla firmware never range-checks. A corrupted bus frame can be read as one of these commands by every module that has Remote enabled. On a module without the check it can write over memory outside the preset bank, or loop erasing and rewriting flash until power-off.

*New in 30.1C2.* A Copy or Exchange whose last slot is above 29, whose first slot is after the last, or whose destination range runs past slot 29 is ignored: nothing is written to flash, and the module carries on as if the frame had not arrived. Copy and Exchange inside the bank behave as before. This has been verified in an emulator only; 30.1C2 has not been run on a 267e.

> [!WARNING]
> Do not send an out-of-range Copy or Exchange, in particular one with last slot 255, to a 267e that is not running 30.1C2 or later.

RECALL and SAVE with a slot beyond 29 are not range-checked in any 267e build. A RECALL of such a slot is acted on and loads meaningless values. Preset managers do not send such slots.
