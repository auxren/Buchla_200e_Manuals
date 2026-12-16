# Known issues

## Slot count

The guide says 20 slots; the firmware keeps a station list of 21 entries. The reason is not documented. **Needs verification** by counting the slots on a module.

## Bus preset commands need polling complete

See [Presets, backup and the bus](05-presets-and-bus.md#the-bus-needs-a-polling-complete-message). Original behaviour, unchanged.

## Remote LED

Without a polling complete since power-up, the Remote LED can relight itself soon after being turned off. Original design, unchanged.

## Bus collisions still happen

31.0C2 and later make a collision harmless to the module's receiving side but do not prevent collisions. A message that collides is lost; later messages are read normally. The module's bus-free detection is as in Buchla's firmware.

## Copy and Exchange

Only the slot numbers are checked. A Copy whose destination overlaps its source inside the bank is still accepted. A damaged frame that still looks like a valid in-range command is still carried out. Turn Remote off when you are not using bus preset functions.

## Watchdog

The hardware watchdog stays off, as in Buchla's firmware, because a reset in the middle of a preset save could corrupt flash. A save erases and rewrites the whole preset page, so a power loss in the roughly 20 ms of a save can lose all 30 presets.

## Panel responsiveness

The panel is much more responsive than in 31.0b1, but the processor is still mostly busy scanning the panel.

## Release candidate

31.0C3 has not yet run on hardware (see [Firmware and updates](06-firmware-and-updates.md#test-status)).
