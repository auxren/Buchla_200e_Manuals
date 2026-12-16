# Presets, Remote Enable and the bus

## Presets

The 257e stores **30 presets**, in slots 0 to 29. A preset holds the module's panel state: its knob positions and its switch and mode settings (Buchla's guide says "switch status and pot settings"). The firmware stores 56 bytes per preset, with fourteen knob values among them. All 30 presets live together in one area of the module's flash memory.

- **SAVE** writes the working settings to a slot.
- **RECALL** loads a slot into the working settings.

These are commands from a preset manager on the 200e bus (a 225e or 206e, or for example a Xenomorpher or Bus Buccaneer). Buchla's guide describes the preset manager's own screens: choosing a slot with the data wheel, **store** and **recall**, **last** and **next**, naming presets, copying and exchanging ranges of presets, and backing up to or restoring from a memory card. Those controls belong to the preset manager, not the 257e.

The 257e accepts bus SAVE and RECALL only while Remote Enable is on. A SAVE or RECALL with a slot number above 29 is ignored. *New in 30.2C1.*

> [!WARNING]
> The panel has no SAVE or RECALL of its own, apart from the Remote Enable tap below. Presets are in flash memory. Keep a backup of your presets.

## Remote Enable

The **rem enable** button and the bus commands for Remote Enable and disable control one setting. When it is on, the module takes part in the preset manager's presets: it responds to RECALL and SAVE (and Copy, Exchange, card BACKUP and card RESTORE). When it is off, it ignores them. Buchla's guide says you can leave a module's Remote Enable off to keep it out of a store or recall, which is useful when you are making variations of one preset.

- **Tap** the button. Once a preset manager has polled the module, a tap turns Remote Enable on or off. The guide says the lit light means connected.
- **Hold** the button for about a second (the guide says a "sustained press"): if a preset manager is polling the bus, the module announces its version, which the preset manager displays.
- **Tap with no preset manager polling:** the module **saves its current settings to preset slot 0.** This is Buchla's behaviour, unchanged in the community builds.

> [!WARNING]
> Tapping Remote Enable on a module that no preset manager has polled since power-up overwrites preset slot 0.

> [!NOTE]
> Buchla's guide says that on the 256e a different switch (the A breakpoint switch) is used instead of the remote button to read the version. The firmware shows the 257e uses its Remote Enable button for the tap and hold, as the other modules do.

> [!IMPORTANT]
> **Needs verification:** what the rem enable light shows before the first poll. The firmware notes do not say.

## Knobs after a recall and at power-up

A knob cannot show the value a preset recalled, so the module keeps a "virtual" value, and the sound follows that rather than the knob. When you move a knob, the virtual value moves towards the knob position, faster or slower than the knob moves, until the two agree. The guide describes this and says some modules only act once you have caught the value instead.

The firmware agrees with the idea. A knob counts as moved once it has changed by more than a small hysteresis margin, on its third change within a second, and then it catches up proportionally. The 257e starts at power-up from preset 0, not from the panel positions. A knob takes effect once you have turned it.

Switch settings are simpler: the lights show the true setting.

## Module ID and the bus address

The guide says modules of which several may be in one system carry a module ID, set with DIP switches on the back. The 257e's firmware takes its bus address from a value set when it starts, rather than a fixed number, which fits a switch-selected ID. The firmware notes did not trace where the value comes from.

> [!IMPORTANT]
> **Needs verification:** whether your 257e has ID switches, how they are set, and whether a preset manager sees one or two 257e entries. The firmware notes record that a bus sweep found an address answering at 16 (0x10) and none at 17 (0x11) on one system.

## BACKUP and RESTORE

A preset manager can BACKUP the module's presets to a memory card and RESTORE them. The guide recommends a backup before you reprogram a module.

> [!WARNING]
> **Take a BACKUP before loading new firmware.** Loading erases the presets. The release notes say the update contains an empty preset bank, as Buchla's does. No card BACKUP or RESTORE of a 257e is recorded as tested.

The firmware acts on a BACKUP or RESTORE only when it is addressed to this module, and finishes with a reply to the preset manager.

## Copy and Exchange safety notice

> [!WARNING]
> **Notice (2026-12-04): bus Copy/Exchange commands can damage flash.** The 200e bus preset commands Copy (0x07) and Exchange (0x08) carry slot numbers that stock Buchla firmware never range-checks. A corrupted bus frame, for example one cut short by bus noise or a misbehaving device, can be read as one of these commands by every module that has Remote enabled. On a 257e running stock 30.2 or 30.2C1 it can write over memory outside the preset bank, or loop for ever erasing and rewriting flash. 30.2C2 range-checks the slot numbers.

In 30.2C2 a Copy or Exchange is carried out only if the last slot is 29 or less, the first slot is not after the last, and the destination range ends at slot 29 or before. Anything else is ignored: nothing is written. Copy and Exchange inside the bank do what they did before. *New in 30.2C2.*

> [!WARNING]
> Do not send an out-of-range Copy or Exchange to a module that is not running 30.2C2 or later. Do not send one with a last slot of 255.

Only the slot numbers are checked. A copy whose destination overlaps its source inside the bank is still accepted, as in Buchla's firmware. A damaged frame that still looks like a valid in-range Copy or Exchange is still carried out. Turning Remote Enable off when you are not using bus preset functions is the safest setting.

> [!IMPORTANT]
> **Needs verification:** the range check has been run in an emulator only. The release notes suggest a test on a module: with Remote on, a Copy of slot 0 to slot 1 should copy, and a Copy of first slot 0, last slot 0 to destination 30 should change nothing.

## Messages the module sends

- After loading a preset, the module sends a short reply on the bus. Its last byte now carries the module's own address; before, it was an accidental value. *New in 30.2C1.*
- The module answers a poll from the preset manager, and a QUERY addressed to it (for the version, for example).

Bus messages are never read as MIDI by this module: bus MIDI is not implemented on the 257e.
