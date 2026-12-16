# Known issues

These apply to 30.1C2 and are unchanged from Buchla's 30.1 unless stated. The community release notes keep the full list: [KNOWN-ISSUES.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/267e/30.1C2/KNOWN-ISSUES.md).

## Do not install over 30.2

Some modules carry 30.2, which cannot be recovered. See [Firmware and updates](06-firmware-and-updates.md#check-your-version-first).

## Installing erases the presets

The update contains an empty preset bank, as Buchla's own does. Take a BACKUP first.

## Not yet run on hardware

30.1C2 is emulator-verified and independently reviewed. Its predecessor 30.1C1 was loaded and checked on one module, but its save-and-recall behaviour of the mix knobs was not checked on the bench at the time, and no long soak has been done.

## The mix knobs after power-up or a recall

The two mix knobs follow the stored preset. After power-up or a recall, a knob's position can differ from the mix in use until you turn it. See [Presets, backup and the bus](05-presets-and-bus.md#the-mix-knobs-are-recalled-with-presets).

## Buttons

The buttons share one debounce state and a lockout of about a tenth of a second: a second button pressed shortly after the first can be ignored.

## Timing runs about 9 percent fast

The module's internal time base is about 9 % faster than nominal, so button hold times are that much shorter than intended (the 1.5 s hold is about 1.36 s). Other time-based behaviour may be affected too; see [Random voltages](03-random-voltages.md#fluctuating-voltages).

## Waits on the bus

Some bus transfers wait with no time limit and the hardware watchdog is off. A stuck bus can freeze the module until power-cycle. The event queue can silently drop events if the main program stalls, and a bus frame arriving at the wrong moment can corrupt a panel event being queued.

## Preset slots are not range-checked

RECALL and SAVE with a slot above 29 are still acted on. Copy and Exchange are range-checked in 30.1C2 and later.

## No calibration

The module has no calibration routine. Control voltage inputs are added with fixed gains in the firmware.

## Version information

The firmware-card image header still reads 30.1; that is cosmetic. The module reports 30.1C2 once a preset manager has polled the bus.
