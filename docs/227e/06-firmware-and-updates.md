# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 30.1 (from buchla.com, dated 2019-06-04) | The stock firmware the community builds are based on |
| [30.1C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/227e/30.1C1/RELEASE-NOTES.md) | Superseded by 30.1C2. Still a sound choice if you want only the button fix and Buchla's flash layout. |
| **[30.1C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/227e/30.1C2/RELEASE-NOTES.md)** | **Current.** Pre-release (release candidate 2). Tested on one module. |

This manual describes 30.1C2. The module reports its version as **30.1C2**. The firmware-card image header still reads 30.1; that is cosmetic.

## Version history

| Version | What it added |
|---|---|
| [30.1C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/227e/30.1C1/RELEASE-NOTES.md) | A quick button tap is no longer missed: a change is believed after two looks in a row instead of three. A press of about 21 ms or longer always registers, one of about 11 to 21 ms sometimes, and shorter blips are still ignored. Flashed on one module 2026-10-20. |
| [30.1C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/227e/30.1C2/RELEASE-NOTES.md) | Pan mode on the swirl inputs, a short swirl press acting on release, RESTORE no longer writing stale data after a failed read, and range checks on block move and exchange. Loaded on one module 2026-11-04. |

The full list of fixes is [FIXED-BUGS.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/227e/30.1C2/FIXED-BUGS.md).

## Before you update

> [!WARNING]
> **Back up your presets first.** Put the 227e in Remote Enable before the backup. A backup that comes back empty has failed. The preset bank page is not written by the update, but keep a backup anyway. See [Presets, backup and the bus](05-presets-and-bus.md#backup-and-restore).

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter with SiUtil or the Flash Programming Utility, an Atmel/Microchip JTAG tool, or any other JTAG/C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. The files are meant only for the firmware-card route or a device that stands in for the card.

Keep Buchla's own 30.1 or 30.1C1 on hand so you can go back. This is a pre-release; flash it only on a module you can afford to reflash.

## How to install

The full steps are in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/227e/30.1C2/INSTALL.md). Buchla's own description of the procedure (guide pages 12-13) is: shut the system down, insert the firmware card, hold the target module's Remote Enable switch while switching on the power, release after two or three seconds, and wait up to two minutes for the module to program itself. In outline for 30.1C2:

1. Put the image on a card or a device that stands in for the card. 30.1C2 comes as a `.hex` for Buchla's USB Firmware Card and as a 64 KB `.card.bin` for a stand-in.
2. Power off the 200e system, then power it on **while holding the 227e's Remote Enable switch**. Keep holding until the module's LEDs change.
3. Wait one to two minutes for the module to program itself, then power-cycle the system normally.
4. Hold Remote Enable and check the version shown is **30.1C2**. Compare the sha256 of the file you loaded with `SHA256SUMS`.

Stop serving the card from a stand-in before you press Remote Enable again.

### What has been tried

30.1C2 was loaded on one module on 2026-11-04 from a Xenomorpher serving the card image, not from Buchla's USB Firmware Card. The first attempt stalled at the loader's first read and wrote nothing; the module kept its old firmware. The second attempt completed. The cause of the stall is not established. The preset bank read back identical before and after the load.

> [!IMPORTANT]
> **Needs verification:** Buchla's USB Firmware Card route has not been tried with 30.1C2, and it has not been checked whether Buchla's firmware utility puts the whole image on the USB card. The image also programs two flash pages (0x3400 and 0x3600) that Buchla's update never writes; they lie inside the area the loader rewrites during any update, which is confirmed on one module through the stand-in route.

## If a load goes wrong

From the loader's code, not yet shown by interrupting a load: the loader sits in a locked area no update erases, and powering on with Remote Enable held and a card in the slot starts a new load, so a failed load should be redoable. On the bench, a load that stalled before erasing kept the old firmware and the retry succeeded.

## Going back

To go back, reflash Buchla's own 30.1, or 30.1C1, the same way. Read [the downgrade caveat](07-known-issues.md#going-back-to-301-or-301c1-with-pan-presets) first if you stored pan presets.
