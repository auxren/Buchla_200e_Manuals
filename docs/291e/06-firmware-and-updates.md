# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 30.1 (from buchla.com) | The stock firmware the community builds are based on |
| 30.1C1 | Superseded by 30.1C2 |
| **30.1C2** | **Current.** Release candidate: emulator-verified and independently reviewed, not yet run on hardware. |

This manual describes 30.1C2. The module reports its version as **30.1C2**. The firmware-card image header still reads 30.1; that is cosmetic.

## Version history

| Version | What it added |
|---|---|
| [30.1C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/291e/30.1C1/RELEASE-NOTES.md) | Five ways to hang the module closed (see below) |
| [30.1C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/291e/30.1C2/RELEASE-NOTES.md) | Range check on the bus Copy and Exchange commands |

The full list of fixes is in [FIXED-BUGS.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/291e/30.1C2/FIXED-BUGS.md).

## What the fixes mean for you

All five 30.1C1 fixes stop the module hanging until a power cycle. You will not notice them in normal use.

1. **A certain key code** (number 19) used to stop the module for good. It is now treated like an unused key.
2. **A key chip line that stays active** (a stuck key, a slow release, a chip fault) used to freeze the module. The wait is now limited to about half a millisecond, and key reading comes back on its own.
3. **The key buffer** used to erase all 128 unread presses when it filled. It now drops the new press instead.
4. **A display that does not answer** (missing, faulty or busy) used to freeze the module. The wait is now about 3 milliseconds; with a faulty display a character may come out garbled instead.
5. **A stuck bus** used to freeze the module at its next bus message. Each wait is now limited to about 15 milliseconds.

*New in 30.1C1.* The 30.1C2 build adds the Copy and Exchange range check described in [Presets, backup and the bus](05-presets-and-bus.md#copy-and-exchange-safety-notice). *New in 30.1C2.*

## Before you update

- Take a **backup** of your presets if your system has any (see [Presets, backup and the bus](05-presets-and-bus.md#backup-and-restore)).
- Keep Buchla's own 30.1 on hand, so you can go back.

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter, an Atmel/Microchip JTAG tool or any other JTAG or C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. Use only the USB Firmware Card route or a device that stands in for the card.

## How to update

The full steps are in the [30.1C2 INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/291e/30.1C2/INSTALL.md). In outline, they match the procedure in Buchla's guide:

1. Power off the 200e system and connect the USB Firmware Card to your computer.
2. In Buchla's firmware utility, load `291Ev301_30.1C2.hex` onto the card. Wait for the card LED to finish.
3. Put the card in the 200e card slot.
4. Power on the system while holding the module's firmware-load button (the Remote Enable switch on most modules). Keep holding until the module's LEDs change; the guide says to release after two or three seconds.
5. Wait one to two minutes for the module to program itself, then power-cycle the system.
6. Check that the version announcement reads **30.1C2**.

The update writes only the flash areas Buchla's own update writes, and does not touch the preset bank. To go back to 30.1C1 or to Buchla's 30.1, load that file the same way.

> [!IMPORTANT]
> **Needs verification:** which switch on the 291e is the firmware-load button. The release notes say "Remote Enable on most modules". Check Buchla's instructions for your module.
