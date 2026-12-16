# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 30.2 (from buchla.com) | The stock firmware the community builds are based on |
| 30.2C1 | Superseded by 30.2C2. Loaded on one module on 2026-11-19; the load worked and it reported 30.2C1. |
| **30.2C2** | **Current.** Release candidate: emulator-verified and independently reviewed, **not yet run on hardware**. |
| 30.2C3 | Beta and unlisted. 30.2C2 plus a power-up light show. Emulator-verified only. |

This manual describes 30.2C2. The module reports its version as **30.2C2**.

> [!WARNING]
> 30.2C2 has not been loaded onto a module. Flash it only on a module you can afford to reflash.

## Version history

Version numbers are Buchla's version, then `C` for a community build, then a revision number.

| Version | What it added |
|---|---|
| [30.2C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/257e/30.2C1/RELEASE-NOTES.md) | Three robustness fixes: a bus SAVE or RECALL for a slot beyond 29 is ignored; the reply after a preset load ends in the module's own address; a bus message can no longer corrupt a panel or timer event being queued. |
| [30.2C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/257e/30.2C2/RELEASE-NOTES.md) | Adds the Copy/Exchange range check. Nothing else changes. |
| [30.2C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/257e/30.2C3/RELEASE-NOTES.md) | Experimental power-up light show (unlisted). |

Nothing in these builds changes how the module processes voltages or what the panel does. The full list of fixes is [FIXED-BUGS.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/257e/30.2C2/FIXED-BUGS.md).

## Before you update

> [!WARNING]
> **Back up your presets first.** The update contains an empty preset bank, as Buchla's own does, so installing erases the presets. See [Presets](05-presets-and-bus.md#backup-and-restore).

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter with SiUtil or the Flash Programming Utility, an Atmel/Microchip JTAG tool, or any other JTAG/C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. The files are meant only for the firmware-card route or a device that stands in for the card.

Check that your 257e reports **30.2** before you start (hold Remote Enable with a preset manager polling); if it reports anything later, do not install. Keep Buchla's own 257E 30.2 on hand so you can go back.

## How to install

The full steps are in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/257e/30.2C2/INSTALL.md). In outline:

1. Put the card image (`257Ev302_30.2C2.card.bin`) on a card stand-in that supports the larger 224 KB card layout, for example a Xenomorpher serving it as its firmware card. The 64 KB stand-ins for the 8-bit modules cannot serve it. The stand-in must be running before the 257e powers up.
2. Power off the 200e system, then power it on **while holding the 257e's Remote Enable button**. Keep holding until the loader has finished reading the card. The module reads the card once, in under a minute, and programs itself as it reads.
3. Power-cycle the system normally.
4. Check the module announces **30.2C2**. Compare the file's sha256 with `SHA256SUMS`.

Buchla's guide describes the same method: card in, hold the module's Remote Enable (or its substitute) while turning the power on, release after two or three seconds, wait up to two minutes.

> [!NOTE]
> The guide says the substitute switch for the 256e is a breakpoint switch. For the 257e, the guide's page does not name a substitute. The community INSTALL.md says Remote Enable, and the one load done so far (30.2C1) worked that way.

Buchla's USB Firmware Card route with the `.hex` file has not been tried with this image.

> [!IMPORTANT]
> **Needs verification:** the USB Firmware Card route, with any 257e community build.

### What the image covers

Buchla's own `257Ev302.hex` includes 32 KB for the area in front of the application, where the module's loader lives. The community image contains the application only and leaves the loader alone. The one load done so far confirmed that the loader accepts such an image. The image also adds a little code in unused space inside a flash page the update already writes.

## Going back

To go back to 30.2C1 or to stock, load that image the same way and take a BACKUP first. Buchla's file includes the loader area; loading it from a card has not been tried.

## The unlisted 30.2C3 beta

**30.2C3** is a beta for bench testers, shared by direct link, not in the catalog, and not a stable release. It is 30.2C2 plus one change. See its [release notes](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/257e/30.2C3/RELEASE-NOTES.md), [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/257e/30.2C3/INSTALL.md) and [known issues](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/257e/30.2C3/KNOWN-ISSUES.md).

- **Power-up twinkle.** Each time the module powers up, its indicator lights and the two small dot-matrix displays twinkle at random for about 5 seconds, then show the normal state. This tells you the module runs community firmware. It happens once per power-up.
- The module works normally during the twinkle: knobs, buttons, CV processing, presets and the bus behave as in 30.2C2. Only the lights are taken over, and what you change shows when the twinkle ends.
- Each frame lights only what Buchla's firmware can itself light.
- It reports **30.2C3**.

Status: emulator-verified only, not yet run on a module, and not yet independently reviewed. The start-up sequence itself was not run in the emulator; that the twinkle begins at power-up was checked by reading the code.

> [!IMPORTANT]
> **Needs verification:** 30.2C3 on a module: how the twinkle looks and which lights it lights; that the module follows the knobs and answers a preset manager during it; that it does not come back after it ends. The release notes list a full set of checks.
