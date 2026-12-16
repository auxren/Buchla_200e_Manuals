# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 31.2 (from buchla.com, 11/26/2024) | The stock firmware the community builds are based on |
| 31.2C1, 31.2C2 | Superseded |
| 31.2C3 | Superseded by 31.2C9. Previous published build and the one to go back to |
| **31.2C9** | **Current.** Release candidate |

This manual describes 31.2C9. The module reports its version as **31.2C9**. 31.2C4 to 31.2C8 were internal builds loaded only on the maintainer's bench module, never published.

## Version history

Version numbers are Buchla's version, then `C` for a community build, then a revision number.

| Version | What it added |
|---|---|
| [31.2C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/259e/31.2C1/RELEASE-NOTES.md) | Four fixes: panel freeze when a preset manager stops acknowledging, half-updated knob values, bus message delaying the audio engine, lost short button taps |
| [31.2C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/259e/31.2C2/RELEASE-NOTES.md) | Original wavetables, selected by holding TIMBRE at power-up |
| [31.2C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/259e/31.2C3/RELEASE-NOTES.md) | The Twisted or Original choice is remembered |
| [31.2C9](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/259e/31.2C9/RELEASE-NOTES.md) | Bus receive hardening with the Copy/Exchange range check, timbre scan mode, CV calibration of the pitch inputs, custom transfer tables |

The release notes, each with its fixed-bugs list, are in `259e/<version>/`. The list of changes for the current build is [FIXED-BUGS.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/259e/31.2C9/FIXED-BUGS.md).

### Hardware test status

| Build | Tested on hardware |
|---|---|
| 31.2C1 | One module: flash over the bus, boot, QUERY, preset BACKUP, version report, panel taps, knobs and sound. The freeze scenario, card RESTORE, SAVE and RECALL across a power cycle and a long soak were not run |
| 31.2C2 | Same module, 2026-10-20: power-up with TIMBRE held brings up the Original tables |
| 31.2C3 | Same module, 2026-10-20: flashed through the card route, reports 31.2C3, the chosen mode survives power cycles |
| 31.2C9 | One module, 2026-12-04 and 2026-12-05: normal play, calibration record and preset bank intact through the load, many hours of bus MIDI with cut-short frames and no freeze, and the new scan gesture. Emulator only: the Copy/Exchange/RECALL/SAVE range checks, the custom-table commands, parts of the calibration commands. No independent review |

## Before you update

> [!WARNING]
> **Back up your presets first.** The update programs only the program area, and the release notes say it does not write the preset bank, the calibration page or the user-table area, but take a backup as you would before any firmware change. See [Presets, Remote Enable and the bus](06-presets-and-bus.md#backup-and-restore); Remote Enable must be on for a card BACKUP to do anything.

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter with SiUtil or the Flash Programming Utility, an Atmel/Microchip JTAG tool, or any other JTAG/C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. The files are meant only for the USB Firmware Card route or a device that stands in for the card.

Keep Buchla's own 259E 31.2 and the previous community build, 31.2C3, on hand so you can go back. This is a release candidate; flash it only on a module you can afford to reflash. Do not flash while the 200e system is under power if your tool warns you not to.

## How to install

Buchla's guide says a module's firmware is updated by shutting the system down, inserting the firmware card, then powering the system on while holding the target module's remote enable button, releasing it after two or three seconds, and waiting up to two minutes for the module to finish. The full steps for this build are in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/259e/31.2C9/INSTALL.md). In outline:

1. Load `259Ev312_31.2C9.hex` onto Buchla's USB Firmware Card with Buchla's utility. The file name keeps Buchla's pattern so the utility reads the module and version from it. Alternatively, a device that stands in for the card can serve `259Ev312_31.2C9.card.bin`, the same image laid out as a 64 KB card image. A Xenomorpher with firmware-card mode can serve it.
2. Power off the 200e system, put the card in the card slot, then power on **while holding the 259e's REMOTE button**. Keep holding until the module's LEDs change.
3. Wait one to two minutes for the module to program itself, then power-cycle the system normally.
4. Check the module announces **31.2C9**: with a preset manager polling, hold REMOTE for half a second. Also compare the checksum of the file you loaded with `SHA256SUMS`.

The card image's header still reads version 31.2; that is cosmetic.

## Going back

Reflash [31.2C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/259e/31.2C3/INSTALL.md), 31.2C2, 31.2C1 or Buchla's own 31.2 the same way. Things the 31.2C9 build may have stored stay in flash and earlier builds ignore them: the Twisted or Original choice and any pitch calibration record (calibration page), and the custom-table map and user tables.

> [!WARNING]
> One case matters when going back to 31.2C3 from a module whose Twisted or Original choice memory is full (752 changes): 31.2C3 can append one more byte over the calibration slot area. That does not touch presets, but it can invalidate a calibration slot, so the module falls back to an older valid slot or to stock scaling. Also, a module that had made more than 752 changes on 31.2C3 may forget its remembered mode when 31.2C9 loads; hold SHAPE or TIMBRE at power-up to set it again. See [Known issues](10-known-issues.md#going-back-to-312c3-or-earlier).

## Media

The firmware repository's `259e/media` folder holds an animation of the factory transfer tables. It is not reproduced in this manual.
