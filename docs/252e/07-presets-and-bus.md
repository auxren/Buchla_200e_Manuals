# Presets, backup and the bus

## Presets

The 252e stores **30 presets**, numbered 1 to 30 in the release notes and in the preset manager's display. A preset holds the module's panel state: the rings and their cells, and the settings that describe them. Presets are stored in the module's own flash memory.

Buchla's guide describes the usual way to work: a preset manager (225e or 206e) names, saves and recalls presets for every module in the system at once. A module takes part only while its **remote enable** is on; a module with remote enable off ignores store and recall, which is useful for making variations of one preset on the other modules. See Buchla's guide, pages 8 to 13, for the preset manager itself.

Power-up always loads preset 1. The module does not remember which preset was last used.

### Remote Enable

- **Hold** Remote Enable for about a second: the module announces its firmware version on the bus, and a preset manager shows it. (Buchla's guide says the same of most modules.) The same button is used to start a firmware load; see [Firmware and updates](08-firmware-and-updates.md#how-to-install).
- **Tap** Remote Enable with no preset manager present: in Buchla's 30.2, and in 30.2C2, the tap **saves the current settings to the current preset**. Buchla's guide says the LED then goes out. *Changed in 30.2C3: a tap no longer saves.*

> [!WARNING]
> In 30.2 and 30.2C2, a tap of Remote Enable with no preset manager attached overwrites the current preset, and that is easy to do by accident. Without a preset manager the current preset is always preset 1, so a stray tap overwrites preset 1.

> [!NOTE]
> The guide says that without a preset manager you can call up presets using MIDI preset commands on the internal bus, from the USB Firmware Card in USB MIDI mode (225m) or from a 225h. Release 30.2C3's notes say that, standalone, the current preset in 30.2 was always preset 1 and only a preset manager could change it. Which of these applies to a program change sent through a 225m or 225h is not established.

> [!IMPORTANT]
> **Needs verification:** whether a MIDI preset command from a 225m or 225h changes the preset a later Remote Enable tap saves into, and which LED behaviour you get after a tap (the guide says the LED goes out).

Community build 30.2C3, which is not listed, adds panel presets without a preset manager. See [Firmware and updates](08-firmware-and-updates.md#experimental-build-302c3-unlisted).

### Saving can stall the module

A preset SAVE pauses the module for a moment, as in Buchla's 30.2. A running rhythm can hiccup at that moment, and panel events during the save can be lost. This is stated in the release notes of 30.2C3 for every preset save in 30.2; the firmware study of the 252e records the same: saves write large blocks to flash while the main loop is stalled.

## BACKUP and RESTORE

A preset manager can back up a module's presets to a memory card and restore them (Buchla's guide, "Backing up your system"). Take a BACKUP before you flash new firmware: the guide recommends it before any reprogramming.

Long operations such as SAVE and BACKUP can drop panel events while they run.

## Copy and Exchange safety notice

> [!WARNING]
> **Notice (2026-12-04): bus Copy/Exchange commands can damage flash.** The 200e bus preset commands Copy (0x07) and Exchange (0x08) carry slot numbers that stock Buchla firmware never range-checks. A corrupted bus frame, for example one cut short by bus noise or a misbehaving device, can be read as one of these commands by every module that has Remote enabled. On a 252e running Buchla's 30.2 or 30.2C1, that can write over memory outside the preset bank, or loop for ever erasing and rewriting flash until power-off.

30.2C2 checks the slot numbers. A Copy or Exchange is carried out only if the last slot is 29 or less, the first slot is not after the last, and the destination range ends at slot 29 or before. Anything else is ignored: nothing is written to flash and the module carries on. Commands inside the bank behave as before. *New in 30.2C2.* This check has been run only in an emulator; see [Firmware and updates](08-firmware-and-updates.md#test-status).

> [!WARNING]
> Do not send a Copy or Exchange with an out-of-range slot (for example a last slot of 255) to a 252e that is not running 30.2C2 or later.

The check is limited:

- Only the slot numbers are checked. A Copy whose destination overlaps its source inside the bank is still accepted, as in Buchla's firmware.
- A damaged frame that still looks like a valid in-range Copy or Exchange is still carried out.

Turning **Remote off** when you are not using bus preset functions remains the safest setting.

## Bus waits

Several bus transfers in the 252e wait with no time limit, and the hardware watchdog is off, as in Buchla's 30.2. A stuck bus can freeze the module until power-cycle.
