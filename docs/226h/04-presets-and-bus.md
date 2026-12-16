# Presets, backup and the bus

The guide's preset material (pages 8 to 13) applies to every module that stores presets; the guide has no 226h-specific preset text, so this chapter is limited to what the firmware evidence adds.

## Presets

A 200e module keeps its knob and switch settings in its own memory. A preset manager (a 225e or 206e) tells every remote-enabled module to store or recall a numbered preset, so one command recalls a whole system. The guide gives 30 presets, slots 1 to 30 on the manager's screen. The 226h stores 30 records in its flash, 12 bytes each, next to its gain block; this is consistent with the 30-slot bank named in the release notes.

> [!IMPORTANT]
> **Needs verification:** which of the 226h's settings are stored in a preset, how it behaves on recall, and whether it takes part in the knob-catching behaviour the guide describes.

## Remote Enable

A module takes part in preset commands only while it is remote enabled. The guide says a sustained press of most modules' remote enable switch displays the software version on the manager's LCD. The firmware evidence for the 226h shows a Remote setting that can be toggled and a version announcement on the bus, but not which control.

> [!IMPORTANT]
> **Needs verification:** which button on the 226h is Remote Enable, and whether a hold on it gives the version announcement. The install instructions only say "Remote Enable on most modules".

To check a build, attach a preset manager and look for the version (**30.1C2**) on the bus; there is no other documented way.

## Copy and Exchange

The manager's Copy and Exchange commands carry a first, last and destination slot. In Buchla's firmware and in 30.1C1 these were not checked, so a damaged bus frame could overwrite memory outside the preset bank or loop erasing flash. In 30.1C2 the module ignores a command if the last slot is above 29, the first slot is after the last, or the destination range runs past slot 29. *New in 30.1C2.* Commands inside the bank behave as before, including a copy whose destination overlaps its source.

> [!WARNING]
> A damaged frame that still looks like a valid in-range Copy or Exchange is still carried out. Turn **Remote off** when you are not using bus preset functions.

## Backup and restore

The guide recommends a full backup of the system to a memory card before reprogramming a module, and says restoring a single module into another system works only with the same module ID. The 226h's backup behaviour has not been examined.

> [!IMPORTANT]
> **Needs verification:** whether the 226h has a module ID setting, and how it responds to card BACKUP and RESTORE.

## Waits on the bus

Some bus transfers in the firmware wait without a time limit, and the hardware watchdog is off. A stuck bus can freeze the module until you power-cycle. This is unchanged from Buchla's 30.1.
