# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 226H 30.1 (from buchla.com, dated 2019-06-04) | The stock firmware the community builds are based on |
| 30.1C1 | Superseded by 30.1C2 |
| **30.1C2** | **Current listed build.** Release candidate, emulator-verified and independently reviewed, not yet run on hardware. |
| 30.1C3 | Unlisted beta, see below. |

This manual describes 30.1C2. The module reports its version as **30.1C2**. The firmware-card image header still reads 30.1, which is cosmetic.

## Version history

Version numbers are Buchla's version, then `C` for a community build, then a revision number.

| Version | What it added |
|---|---|
| [30.1C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/226h/30.1C1/RELEASE-NOTES.md) | Fast encoder turns keep counting |
| [30.1C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/226h/30.1C2/RELEASE-NOTES.md) | Copy and Exchange range check |
| [30.1C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/226h/30.1C3/RELEASE-NOTES.md) | Power-up LED twinkle (beta, unlisted) |

## Before you update

> [!WARNING]
> **Back up your presets first, and write down your gain settings.** The update writes the flash areas Buchla's own update writes. Do not count on presets or gains surviving it; see [Calibration](03-cv-notes-and-calibration.md#does-a-firmware-update-keep-the-gains).

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter with SiUtil or the Flash Programming Utility, an Atmel/Microchip JTAG tool, or any other JTAG/C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. The files are meant only for the USB Firmware Card route or a device that stands in for the card.

Keep Buchla's own 30.1 on hand so you can go back. Do not flash while the 200e system is under power if your tool warns you not to.

## How to install

The full steps are in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/226h/30.1C2/INSTALL.md). In outline:

1. With the system off, put `226Hv301_30.1C2.hex` on Buchla's USB Firmware Card using Buchla's firmware utility, and put the card in the system. Or serve `226Hv301_30.1C2.card.bin` from a card stand-in that supports the larger 224 KB card layout; the 64 KB stand-ins used for 8-bit modules cannot.
2. Power on **while holding the 226h's firmware-load button** (Remote Enable on most modules), and hold until the module's LEDs change. The guide says to hold two or three seconds.
3. Wait one to two minutes for the module to program itself, then power-cycle normally.
4. With a preset manager attached, check the module announces **30.1C2**.

> [!IMPORTANT]
> **Needs verification:** which button on the 226h starts a firmware load. The release instructions do not name it.

## Going back

To return to Buchla's 30.1, load its `.hex` the same way. To go back to [30.1C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/226h/30.1C1/INSTALL.md), load its files the same way. Take a BACKUP first.

## Unlisted beta: 30.1C3

30.1C3 is 30.1C2 plus a power-up visual: all ten LEDs twinkle at random for about five seconds at every power-up, then show the normal state. It marks community firmware as running. The module works normally underneath (it keeps reading and responding to its CV inputs), but the LEDs hide the panel's real state during those seconds, including anything a preset manager recalls. The twinkle never repeats until the next power-up. The Copy and Exchange check and the encoder fix are the same as 30.1C2.

It is a beta for bench testers: emulator-verified only, not run on a module and not independently reviewed. Its release notes and [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/226h/30.1C3/INSTALL.md) are on the repository. See also its [known issues](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/226h/30.1C3/KNOWN-ISSUES.md).

> [!IMPORTANT]
> **Needs verification:** on a module, how the twinkle looks, that the extra LED updates cause no glitch in the CV response during the first five seconds (the LEDs and the CV converters share one internal connection), and that every LED lights as described.
