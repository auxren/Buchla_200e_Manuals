# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 30.2, 30.6 (from buchla.com) | Stock firmware. 30.6 is what the community builds are based on. |
| 30.6C1 | Listed. The five fixes, no curve shapes. |
| 30.6C3 | Listed. 30.6C1 plus LIN, LOG and EXP curve shapes and cleaner panel lights. |
| **30.6C4** | **Current.** Release candidate. 30.6C3 plus bus and load robustness. |

This manual describes 30.6C4. The module reports its version as **30.6C4** on both processors. The card image's own header still reads 30.6, which is cosmetic.

All three community builds were loaded and tested on one module. See each build's release notes for exactly what was and was not run on hardware.

## Version history

Version numbers are Buchla's version, then `C` for a community build, then a revision number. 30.6C2 was an internal build and was never published.

| Version | What it added |
|---|---|
| [30.6C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/281e/30.6C1/RELEASE-NOTES.md) | Five fixes: cut-short bus messages no longer garble the ones after them; out-of-range RECALL or SAVE no longer locks out later presets; bus Copy and Exchange range check; no lost button presses; no jumps in attack and decay time |
| [30.6C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/281e/30.6C3/RELEASE-NOTES.md) | LIN, LOG and EXP shapes chosen by holding a mode button and saved in presets; the mode light shows the shape; mode taps act on release; no flicker on neighbouring lights |
| [30.6C4](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/281e/30.6C4/RELEASE-NOTES.md) | No freeze on a held bus (waits give up after about 0.25 s); a power-up self-check that refuses to run a damaged or incomplete load; card image ordered so an incomplete load shows; one latent bus-addressing weakness on one processor closed |

The fixed-bug lists are in [30.6C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/281e/30.6C1/FIXED-BUGS.md), [30.6C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/281e/30.6C3/FIXED-BUGS.md) and [30.6C4](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/281e/30.6C4/FIXED-BUGS.md).

## Before you update

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter with SiUtil or the Flash Programming Utility, an Atmel/Microchip JTAG tool, or any other JTAG/C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. The files are meant only for the firmware-card route or a device that stands in for the card.

- Read the version your module announces first. Install only on a 281e that reports 30.6C3, 30.6C1, 30.6 or 30.2, or this build. **Do not install on a 281h** (Buchla's 30.6b builds) or on anything else.
- Keep Buchla's own 281e firmware and the earlier community builds on hand so you can go back.
- Loading does not change the presets, but take a BACKUP of both processors if you want a copy.
- This is a release candidate. Flash it only on a module you can afford to reflash.

## A 281e needs two loads

A 281e has two processors, one for each pair of channels (1 and 2, and 3 and 4). **Each load updates only one of them**: the one whose pair's **quadrature button** you hold while the system powers up. The load button is the quadrature button, **not Remote Enable**. Buchla's guide says the same: use the quadrature switches, one computer at a time.

So load twice: once holding the quadrature button of channels 1 and 2, and once holding the quadrature button of channels 3 and 4. Check each processor's version straight after its own load.

> [!WARNING]
> **Let go of the quadrature button once the load has started.** Do not keep holding it until the load ends. If the button is still held when the new firmware starts, it saves the panel over the current preset.

## How to install

The full steps are in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/281e/30.6C4/INSTALL.md). In outline, with a device that stands in for the card (the route this image has been loaded by):

1. Power off the 200e system. Put the card image (`281Ev306_30.6C4.card.bin`, 33 516 bytes, CRC-32 `d5fe5673`) on the stand-in, for example a Xenomorpher serving it as its firmware card. The stand-in must be running and serving before the 281e powers up.
2. Power on the system **while holding the quadrature button of channels 1 and 2**. Let go once the load has started.
3. Power-cycle the system normally and read that processor's version. It must read **30.6C4**.
4. Make the card image available again if your stand-in turns it off after a load. Repeat steps 2 and 3 holding the **quadrature button of channels 3 and 4**.

Buchla's USB Firmware Card route with the `.hex` file has not been tried with this image. Buchla's own guide describes the general procedure: insert the firmware card with the system off, hold the button, switch on, release after two or three seconds, and wait up to two minutes.

> [!IMPORTANT]
> **Needs verification:** the USB Firmware Card route with `281Ev306_30.6C4.hex`.

## Reading the version

See [Reading the version](06-presets-and-bus.md#reading-the-version). Read versions only with the preset manager running.

## If a load did not complete

The module's loader can silently drop part of a load. After each load, check that processor:

- **It announces 30.6C4 and plays normally:** the load is complete.
- **Its version is blank, garbled or still the old one,** or it does not answer: the load did not complete.
- **Its eight lights alternate in two groups of four,** about four times a second, and it plays nothing: the power-up self-check found the firmware incomplete or damaged and refuses to run it. *New in 30.6C4.*
- **It shows neither normal behaviour nor that pattern,** for example dark and silent: the load stopped right at its start.

In every case but the first, **load that processor again.** The other processor does not need it. Loading again is safe: the loader is never overwritten, a refusing processor can be loaded again the same way, and the presets are not touched. If a second load of the same processor still refuses, go back to 30.6C3.

> [!NOTE]
> The older images you may go back to (30.6C3, 30.6C1, Buchla's) do not have the self-check or the new card order, so for them a blank, garbled or old version is the only sign of an incomplete load. Read the version after each load.

## Going back

Load the older firmware the same way, once per processor, and check both versions.

- **30.6C3:** safe for presets. Its presets are the same as 30.6C4's.
- **30.6C1, Buchla 30.6 or 30.2:** read the caveat below first.

### Going back: set shapes to LIN first

30.6C1 and Buchla's firmware know nothing about curve shapes. If they load a preset saved with a generator on LOG or EXP, they misread that generator's mode. Its mode light stays dark, it no longer cycles or sustains (a trigger fires one envelope and that is all), and its mode button has to be pressed about 240 times before it comes round to a normal mode.

> [!WARNING]
> Set every shaped generator back to LIN and save the preset before going back to 30.6C1 or to Buchla's firmware.

1. While still on 30.6C4, take a BACKUP if you want to keep the shaped versions. Restore such a backup only into 30.6C3 or 30.6C4.
2. For each preset with a shaped generator: recall it, hold the mode button to step that generator back to LIN (steady light), and SAVE the preset again.
3. Then load the older firmware.

If you have already gone back, load 30.6C4 or 30.6C3 again, set the affected generators to LIN, SAVE those presets, then go back. Fixing them on the older firmware also works, but it takes about 240 mode-button presses per affected generator.

Presets saved with every generator on LIN are in the same format as 30.6C1, 30.6 and 30.2 and load unchanged there.

## Where to find Buchla's firmware

Buchla's firmware is on buchla.com under downloads: `281E_306.hex` (30.6, dated 2025-06-02) or `281Ev302.hex` (30.2). Buchla also publishes a second 30.2 build, `281Ev302_is_h.hex`; both announce 30.2, so use the plain one unless you know your module ran the `is_h` build.
