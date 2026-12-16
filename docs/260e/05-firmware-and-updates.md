# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 30.1 (`260Ev301.hex` from buchla.com, dated 2019-06-04) | The stock firmware the community builds are based on |
| 30.1C1 | Superseded by 30.1C2 |
| **30.1C2** | **Current.** Release candidate, emulator-verified and independently reviewed, **not yet run on hardware**. |

This manual describes 30.1C2. The module reports its version as **30.1C2**. Everything not listed below is byte-for-byte Buchla's 30.1.

> [!WARNING]
> Neither community build has been flashed to a module yet. They were checked in a software emulator and reviewed, not tested on hardware. Reports from anyone who flashes one are welcome.

## Version history

Version numbers are Buchla's version, then `C` for a community build, then a revision number.

| Version | What it added |
|---|---|
| [30.1C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/260e/30.1C1/RELEASE-NOTES.md) | The module could freeze completely (display, buttons, everything but the sound) if the bus misbehaved while it was sending the message that a long press of a panel button triggers, or about to start a message. Both waits now give up after a short time. |
| [30.1C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/260e/30.1C2/RELEASE-NOTES.md) | Everything in 30.1C1, plus a range check on the bus Copy and Exchange commands |

## Installing

The full steps are in [INSTALL.md for 30.1C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/260e/30.1C2/INSTALL.md). In summary: put the hex on Buchla's USB Firmware Card, power the system off, insert the card, power on while holding the module's firmware-load button (Remote Enable on most modules), wait one to two minutes, then power-cycle and check the version reads 30.1C2. The guide gives the same procedure.

> [!WARNING]
> Never program the module's chip with a debug adapter or any JTAG/C2 programmer. Buchla locks the flash at the factory; those tools can only get past the lock by erasing the whole chip, which destroys the bootloader, factory tables, calibration and presets. Use only the USB Firmware Card route or a device that stands in for it. See the [community firmware repository README](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/README.md).

Back up your presets first. To go back to stock, reflash Buchla's own 30.1 the same way. A card image of the same firmware is also supplied for devices that stand in for the card; its header still reads 30.1, which is cosmetic.

Hashes for each file are in the release folders' `SHA256SUMS`.
