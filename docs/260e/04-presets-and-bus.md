# Presets, Remote Enable and the bus

## Presets

All knob and switch settings can be stored locally and recalled by a 225e or 206e preset manager (or other bus tools such as a Xenomorpher or Bus Buccaneer). Buchla's guide describes up to 30 presets per system, each recalled by sending its number to every module with Remote Enable on. The community release notes agree: the preset bank has 30 slots, numbered 0 to 29.

The guide's general chapter on the preset manager covers selecting, storing and recalling presets, naming them, copying and exchanging groups, and backup to a memory card. This module takes part in all of it when Remote Enable is on.

> [!IMPORTANT]
> **Needs verification:** the firmware survey found no flash-writing code in the parts of the 260e firmware it traced, and describes the module's state as living in RAM, while the guide and the community release notes both say presets are stored in the module and that Copy and Exchange rewrite flash. Before relying on presets on this module, store one, power-cycle the system and recall it. Keep a backup either way.

## Remote Enable

Pressing the Remote Enable switch connects or disconnects the module from the central preset function, and a lit red LED shows a connection (guide). A module with Remote Enable off ignores store and recall, which lets you leave it out of a preset change.

- **Hold** the button: the module announces its version on the bus, and the preset manager shows it on its display. The firmware agrees that a press held for about 0.8 seconds sends a frame on the bus.
- **Tap** the button: toggles Remote Enable (guide). The firmware treats a short press as a separate event from the long hold. What happens on release could not be checked.

> [!NOTE]
> The firmware debounces the panel buttons with three equal samples (roughly 21 to 32 ms), so a very short tap may be missed.

## Module ID

The guide says a module ID is needed only to tell several modules of one kind apart. The community catalogue lists bus addresses 48 and 49 for the 260e.

> [!IMPORTANT]
> **Needs verification:** whether the 260e has module-ID DIP switches and what they do. Buchla says to contact them for instructions on changing an ID.

## Copy and Exchange are range-checked

*New in 30.1C2.* The preset manager's Copy and Exchange commands carry slot numbers. Buchla's 30.1, and 30.1C1, did not check them against the 30 slots. A damaged or misread bus frame could write over memory outside the preset bank, or make the module loop erasing and rewriting flash until power-off. In 30.1C2 such a command is ignored if the last slot is above 29, the first slot is after the last, or the destination would run past slot 29. Commands inside the bank behave as before.

> [!WARNING]
> Keep Remote Enable off when you are not using bus preset functions. It is the safest setting, and the range check does not catch a damaged frame that still looks like a valid in-range Copy or Exchange.

## Backing up

Back up your presets to a memory card with the preset manager before flashing or after changing them. Do not flash firmware without a backup if your system has presets.
