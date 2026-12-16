# Firmware and updates

> [!WARNING]
> **Loading erases the module's 30 presets.** Take a BACKUP first.

> [!WARNING]
> **If your 267e reports version 30.2, do not install any community build.** The community builds are made from Buchla's published 30.1. Some modules carry 30.2, which is not among Buchla's downloads and which the community does not have. Installing replaces it, there is no way back to 30.2, and what 30.2 changed is unknown (it may already contain Buchla's own fix for the mix-knob bug below). The first module a build was loaded on had 30.2 and lost it.

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 30.1 (from buchla.com) | The stock firmware the community builds are based on, and the way back |
| 30.1C1 | Superseded by 30.1C2. Flashed and checked on one module on 2026-11-19. |
| **30.1C2** | **Current.** Release candidate: emulator-verified and independently reviewed, **not yet run on hardware**. |
| 30.1C3 | Unlisted beta: 30.1C2 plus a start-up LED twinkle. Emulator-verified only. See below. |

This manual describes 30.1C2. The module reports its version as **30.1C2**.

## Check your version first

Hold the **Remote Enable** button for a few seconds while a preset manager is polling the bus. The module announces its version and the preset manager shows it. A module announces its version only after a preset manager has polled the bus since power-up.

- **30.1** (or earlier): a community build applies.
- **30.2**: do not install.

## Version history

| Version | What it added |
|---|---|
| [30.1C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/267e/30.1C1/RELEASE-NOTES.md) | The external c.v. to random mix knob of each random section is saved and recalled with presets; the stored mix values cannot push the mix out of range. |
| [30.1C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/267e/30.1C2/RELEASE-NOTES.md) | Bus Copy and Exchange range check. Everything else as 30.1C1. |
| [30.1C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/267e/30.1C3/RELEASE-NOTES.md) | Unlisted beta: Remote Enable LED twinkles for about 5 seconds at power-up. |

The full list of fixes is in [FIXED-BUGS.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/267e/30.1C2/FIXED-BUGS.md). Everything not listed there is byte-for-byte Buchla's 30.1.

## Before you update

> [!WARNING]
> **Back up your presets first.** Loading replaces the preset bank with an empty one, as Buchla's own update does.

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter with SiUtil or the Flash Programming Utility, an Atmel/Microchip JTAG tool, or any other JTAG/C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. The files are meant only for the firmware-card route or a device that stands in for the card.

Keep Buchla's own 267E 30.1 on hand so you can go back. This is a release candidate that has not been run on hardware; flash it only on a module you can afford to reflash.

## How to install

The full steps are in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/267e/30.1C2/INSTALL.md). In outline, with Buchla's USB Firmware Card:

1. Power off the 200e system. Load `267Ev301_30.1C2.hex` onto the card with Buchla's firmware utility and put the card in the 200e card slot.
2. Power on the system **while holding the 267e's Remote Enable button**; keep holding until the module's LEDs change (two or three seconds, according to Buchla's guide).
3. Wait one to two minutes for the module to program itself, then power-cycle the system normally.
4. Check the module announces **30.1C2**, and compare the sha256 of the file you loaded with `SHA256SUMS`.

Alternatively, `267Ev301_30.1C2.card.bin` is a 224 KB card image for a stand-in that supports that larger card (for example a Xenomorpher serving it as its firmware card, running and serving before the 267e powers up). The 267e reads the card once, in about 45 seconds, and programs itself as it reads. This was the route used on hardware for 30.1C1; the USB Firmware Card route has not been tried with these images.

> [!IMPORTANT]
> **Needs verification:** that Buchla's USB Firmware Card utility works with the community `.hex`. The release notes state only that the stand-in route has been loaded.

## Going back

To return to 30.1C1, load its files the same way; see its [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/267e/30.1C1/INSTALL.md). To return to stock, reflash Buchla's 30.1. The presets are erased by either load. There is no way back to 30.2.

## 30.1C3 (unlisted beta)

30.1C3 is in the release folder but is not listed in the community catalog, so update tools will not offer it. It is a beta for bench testers: emulator-verified only, not yet run on hardware, and not independently reviewed. It is 30.1C2 plus one change.

*New in 30.1C3.* At every power-up the **Remote Enable LED** blinks at random for about 5 seconds, then shows its normal state. It is the sign that the module runs community firmware. Only that LED twinkles: the module's other indicators appear to control the module's modes, so they are deliberately left steady. The module works normally during the twinkle.

> [!IMPORTANT]
> **Needs verification:** how the twinkle looks, that it is the Remote Enable LED that blinks (worked out from the firmware, without a schematic), and that the extra LED updates do not disturb the outputs. The release notes give a checklist for testers. The start-up sequence itself was not run in the emulator.

The same warnings apply: it erases presets, and must not be installed over 30.2. See [its release notes](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/267e/30.1C3/RELEASE-NOTES.md).

For the module catalogue and the repository-wide notices, see the [community firmware repository](https://github.com/auxren/Buchla_Community_FW_Releases).
