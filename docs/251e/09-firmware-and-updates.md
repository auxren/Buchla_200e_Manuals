# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 30.7 (from buchla.com) | The stock firmware this community build is based on |
| 30.7C1, 30.7C2 | Superseded. Do not flash. |
| 30.7C3 | Superseded by 30.7C6 |
| **30.7C6** | **Current.** Release candidate. |
| 30.7C6.1 | Experimental and unlisted. 30.7C6 plus optional stage numbering 1 to 50. |

This manual describes 30.7C6. The module reports its version as **30.7C6** (30.7C6.1 also reports 30.7C6).

## Version history

Version numbers are Buchla's version, then `C` for a community build, then a revision number.

| Version | What it added |
|---|---|
| [30.7C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C1/RELEASE-NOTES.md) | Nine fixes: stage knobs no longer skip steps or stop at high speed; two knobs together lose nothing; worn-contact direction errors; first click after power-up; panel redraw after external RECALL or RESTORE; SAVE and RECALL slot check; the "parameter edited" bus message byte; slower, more tolerant button debounce; all-zero-interval freeze. A worn knob misbehaved (the CV-out value snapped to 0), so this build was withdrawn. |
| [30.7C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C2/RELEASE-NOTES.md) | Reworked knob reading that waits for contacts to settle, for each knob separately |
| [30.7C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C3/RELEASE-NOTES.md) | Nine sequencer fixes (tempo drift and accuracy, pulse button during play, trans pulse, lost pulse edge, nested loops, ghost loop, CV stage select flicker, SAVE pause) and the calibration code |
| [30.7C6](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C6/RELEASE-NOTES.md) | Copy/Exchange range check, sync-next ring bound, short-frame drop. The numbering jumps from C3 to C6 because C4 and C5 were internal builds. |
| [30.7C6.1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C6.1/RELEASE-NOTES.md) | Experimental stage numbering 1 to 50 (unlisted) |

The release notes, each with its fixed-bugs list, are in `251e/<version>/`. The full list of fixes for the current build is [FIXED-BUGS.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C6/FIXED-BUGS.md).

## Before you update

> [!WARNING]
> **Back up your presets first.** The update programs the flash page that holds the first byte of the preset bank, as Buchla's own update does. Do not count on your presets surviving it. Take the 251e out of Remote Enable before the BACKUP; see [Presets, backup and the bus](07-presets-and-bus.md#backup-and-restore).

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter with SiUtil or the Flash Programming Utility, an Atmel/Microchip JTAG tool, or any other JTAG/C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. The files are meant only for the firmware-card route or a device that stands in for the card.

Keep Buchla's own 30.7 and the previous community build on hand so you can go back. This is a pre-release; flash it only on a module you can afford to reflash. Do not flash while the 200e system is under power if your tool warns you not to.

## How to install

The full steps are in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C6/INSTALL.md). In outline:

1. Put the card image (`251Ev307_30.7C6.card.bin`) on a card stand-in that supports the larger 224 KB card layout, for example a Xenomorpher serving it as its firmware card. The 64 KB stand-ins for the 8-bit modules cannot serve it.
2. Power off the 200e system, then power it on **while holding the 251e's Remote Enable button**. Keep holding until the module's LEDs change and the loader has finished reading the card.
3. Wait for the module to program itself, then power-cycle the system normally.
4. Hold Remote Enable for about a second and check the module announces **30.7C6**. Also compare the sha256 of the file you loaded with `SHA256SUMS`.

While loading, keep other modules that read the firmware card off the bus. When 30.7C3 was loaded, two attempts stalled part-way.

Buchla's USB Firmware Card route with the `.hex` file has not been tried with this image.

> [!IMPORTANT]
> **Needs verification:** whether Buchla's firmware utility puts the extra flash page on the USB card, and whether it works with this image.

The image programs 113 flash pages: Buchla's 112, plus one page of previously unused space that holds the calibration code. A stored calibration record is not written by the update. Whether a stored record survives a reflash has not been tested.

## Going back

To go back to Buchla's 30.7 or to [30.7C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C3/INSTALL.md), load its image the same way, and take a BACKUP first. 30.7C6 stores nothing new in flash, so going back to 30.7C3 leaves a stored calibration record as it was.

## Experimental stage numbering (30.7C6.1)

The 251e counts its stages 0 to 49 on the panel. **30.7C6.1** lets you choose **1 to 50** instead. It is shared by direct link only, is not listed in the catalog, and is not a stable release. Everything else is exactly 30.7C6. See its [release notes](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C6.1/RELEASE-NOTES.md), [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C6.1/INSTALL.md) and [known issues](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C6.1/KNOWN-ISSUES.md).

- **Default:** 0 to 49, as on 30.7C6.
- **To switch:** hold **all four DISP/EDIT buttons** together for **2 seconds**. All ten displays then show the new first stage number, "1" (stages count 1 to 50) or "0" (back to 0 to 49), for 2 seconds. Then the panel is redrawn.
- **Use it with COPY and CLEAR idle.** Each DISP/EDIT press acts normally until the 2 seconds have passed. If you let go early, nothing is switched. Holding fewer than four buttons never switches.
- **What changes:** only the numbers shown in the stage fields: the playing stage of each of the four sequencers, and the edit stage. The stages, presets, bus messages and sound are unchanged. A preset saved with the setting on is the same preset as one saved with it off.
- **It is saved** in flash and survives power cycles. A later firmware load may reset it to 0 to 49. If the "1" or "0" confirmation **blinks**, the choice could not be saved and applies only until the next power-off.
- **It still reports 30.7C6.** To tell which build you have, compare the file's sha256 with `SHA256SUMS`, or try the chord.
- **Anything outside the panel**, such as a preset manager, still uses 0 to 49.

This build was loaded on one module on 2026-12-16 and the chord switches the numbering. The saved setting after a power cycle, and the other checks listed in its known issues, are not yet checked.

> [!IMPORTANT]
> **Needs verification:** 30.7C6.1 on a module: the setting survives a power cycle; sequences keep playing with no audible change during the chord and during the save; the panel after the chord is redrawn correctly in display mode and stage-edit mode; and with COPY or CLEAR armed, the chord leaves them as they were.
