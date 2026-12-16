# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 30.2 (from buchla.com, dated 2019-06-04) | The stock firmware the community builds are based on |
| 30.2C1 | Superseded by 30.2C2. Listed in the catalog; not run on hardware. |
| **30.2C2** | **Current listed build.** Release candidate: emulator-verified and independently reviewed, **not yet run on hardware**. |
| 30.2C3 | Beta, unlisted. Adds panel presets without a preset manager. Emulator-verified only, not yet run on hardware, not independently reviewed. |

This manual describes 30.2C2. The module reports its version as **30.2C2** on the bus. The card image's header still reads 30.2; that is cosmetic.

## Version history

Version numbers are Buchla's version, then `C` for a community build, then a revision number. Everything not listed in a build's fixed-bugs file is byte-for-byte Buchla's 30.2.

| Version | What it changed |
|---|---|
| [30.2C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/252e/30.2C1/RELEASE-NOTES.md) | Fast knob turns keep producing steps (above roughly 100 steps per second they used to produce none); a second tap on one of the six lockout-protected buttons within 0.2 s now registers (the wait is about 40 ms). |
| [30.2C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/252e/30.2C2/RELEASE-NOTES.md) | Adds the Copy/Exchange range check; replaces 30.2C1. |
| [30.2C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/252e/30.2C3/RELEASE-NOTES.md) | Unlisted beta; see below. |

The full list of fixes for the current build is [FIXED-BUGS.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/252e/30.2C2/FIXED-BUGS.md).

### What the changes mean at the panel

- **Knobs.** After each click the module ignores knob movement from any knob for a short time. In Buchla's 30.2 that wait was about 10 ms and each ignored click restarted it, so a steady fast turn produced nothing. In 30.2C1 and later it is about 7 ms and counted from the last accepted click. Slow and moderate turning, up to about 100 clicks per second, is unchanged. A very hard spin is still thinned out; see [Known issues](09-known-issues.md).
- **Protected buttons.** Six buttons, including two knob push switches, had a shared 0.2 s lockout after each press. It is now about 40 ms.
- **Copy/Exchange range check.** See [Presets, backup and the bus](07-presets-and-bus.md#copy-and-exchange-safety-notice).

Sound, CV outputs, presets, the preset format, the bus protocol and card BACKUP/RESTORE are unchanged.

## Test status

30.2C2 is a release candidate.

- Its code was run in a software emulator. Copy and Exchange commands with out-of-range slot numbers were sent in large numbers, including every combination of the three slot numbers, and each was ignored with no flash write. Commands inside the bank wrote the same data as 30.2C1.
- The change was reviewed independently of its author.
- **It has not been flashed to a module.** The knob and button fixes of 30.2C1 are also unconfirmed on hardware.

> [!IMPORTANT]
> **Needs verification:** on a module, that it reports **30.2C2** after loading, that presets recall and save as usual, that a Copy inside the bank (for example slot 0 to slot 1, with Remote on) copies, and that an out-of-range one (first 0, last 0, destination 30) changes nothing. The knob and button fixes also need a hands-on check.

## Before you update

> [!WARNING]
> **Take a BACKUP of your presets first.** The 30.2C2 update writes only the flash areas Buchla's own update writes, and the notes say it leaves the preset bank alone, but back up before any firmware change. Take the module out of Remote Enable before a card BACKUP if you are not sure of the effects; see [Presets, backup and the bus](07-presets-and-bus.md#backup-and-restore).

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter with SiUtil or the Flash Programming Utility, an Atmel/Microchip JTAG tool, or any other JTAG/C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. The files are meant only for the USB Firmware Card route or a device that stands in for the card.

Keep Buchla's own 30.2 and the previous community build on hand so you can go back. This is a release candidate that has not run on hardware; flash it only on a module you can afford to reflash. Do not flash while the 200e system is under power if your tool warns you not to.

## How to install

The full steps are in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/252e/30.2C2/INSTALL.md). In outline:

**With Buchla's USB Firmware Card (the standard route):**

1. Power off the 200e system. Connect the USB Firmware Card to your computer.
2. In Buchla's firmware utility, load `252Ev302_30.2C2.hex` onto the card. The file name keeps Buchla's pattern so the utility reads the module and version from it.
3. Put the card in the 200e card slot.
4. Power on the system **while holding the 252e's firmware-load button** (Remote Enable on most modules; follow Buchla's instructions for your module). Keep holding until the module's LEDs change. Buchla's guide says to hold for two or three seconds.
5. Wait one to two minutes for the module to program itself, then power-cycle the system normally.
6. Check that the module announces **30.2C2**.

**With a device that stands in for the card:** `252Ev302_30.2C2.card.bin` is the same image laid out as a 224 KB card image of the larger layout used by the 200e's 32-bit modules. It needs a stand-in that supports that larger card (three-byte addressing). The 64 KB stand-ins for the 8-bit modules cannot serve it. Write it to the stand-in, then follow steps 4 to 6.

Compare the files with `SHA256SUMS` in the release folder.

> [!IMPORTANT]
> **Needs verification:** the install notes name Remote Enable only as "on most modules". The 252e's load button is expected to be Remote Enable, which Buchla's guide describes for modules in general, but the release notes do not state it for the 252e specifically.

## Going back

To return to [30.2C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/252e/30.2C1/INSTALL.md), load its files the same way. To return to stock, reflash Buchla's own 252E 30.2 the same way (its `.hex` on the card, powering on while holding the same button). Take a BACKUP first.

## Experimental build 30.2C3 (unlisted)

30.2C3 is a beta that is not listed in the catalog and should be treated as experimental. See its [release notes](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/252e/30.2C3/RELEASE-NOTES.md), [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/252e/30.2C3/INSTALL.md) and [known issues](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/252e/30.2C3/KNOWN-ISSUES.md). It is emulator-verified only: it has not been flashed to a module and has not been reviewed by anyone other than its author. It includes everything in 30.2C2 and reports **30.2C3**. Its additions are:

### Panel presets without a preset manager

This applies only when no preset manager has polled the module since power-up.

| Gesture | Result |
|---|---|
| Hold **Remote Enable** | The pattern-number display shows the current preset, 1 to 30. |
| Hold Remote Enable and turn the **pattern encoder** | Steps through presets 1 to 30, stopping at both ends. |
| Release after turning | Loads the selected preset. |
| Keep holding for **3 seconds** (from the press, or from the last turn) | Saves the current pattern into the selected preset, or the current preset if you did not turn. All LEDs twinkle for 2 seconds, then the panel returns to normal. |
| Tap Remote Enable | Nothing. *Changed from Buchla's 30.2, where a tap saved.* |

With a preset manager on the bus, Remote Enable, its hold, the pattern encoder and bus STORE and RECALL behave exactly as in 30.2C2. After the save, turning the encoder while still holding Remote Enable edits the pattern number again. A save from a preset manager does not twinkle.

### Power-up twinkle

Every power-up, all LEDs twinkle at random for about 5 seconds and then show the loaded preset. It is the sign that community firmware is running. The module works normally during the twinkle; only the LEDs are taken over, so anything recalled in the first 5 seconds is hidden. Power-up still always loads preset 1.

> [!IMPORTANT]
> **Needs verification:** not yet confirmed on hardware: that the encoder used for selecting is the pattern encoder, how the twinkle looks, the 3-second timing, and that saves and recalls from the panel reach flash. The release notes ask testers to report which encoder they turned.
