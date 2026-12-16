# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 31.0b1 | The stock firmware this community build is based on |
| 30.8 (Buchla) | Older stock firmware; the guide's version notes mention it |
| [31.0C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/272e/31.0C1/RELEASE-NOTES.md) | Superseded by 31.0C3. Tested on one module. |
| **[31.0C3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/272e/31.0C3/RELEASE-NOTES.md)** | **Current.** Release candidate: emulator-verified and independently reviewed, not yet run on hardware |

This manual describes 31.0C3. The module reports **31.0C3**. The version is Buchla's number, then `C` for a community build, then a revision number. The firmware-card image header still reads 31.0; that is cosmetic.

## Version history

| Version | What it added |
|---|---|
| 31.0C1 | Seven robustness fixes: no frozen display after quick knob turns; no lag after Remote or other panel controls; the module no longer locks up on a slow, busy or stuck bus (three places); a stray panel key code that halted the module is ignored; a stuck panel-encoder line no longer freezes it; a burst of panel events no longer wipes the queue; card backup and restore no longer hang on a stuck bus |
| 31.0C2 (interim, not published) | After a collision the module keeps answering the bus; a timed-out bus send really stops; more waits are time-limited |
| 31.0C3 | Bus Copy and Exchange commands are range-checked |

No function, panel behaviour or preset format was changed. The full lists are in [FIXED-BUGS.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/272e/31.0C3/FIXED-BUGS.md).

## Test status

> [!WARNING]
> 31.0C3 is a release candidate. The collision fixes from 31.0C2 were loaded on one module and briefly tested: in about three minutes of traffic with Remote held repeatedly, it met six collisions and kept answering where 31.0C1 stopped after three. The Copy and Exchange range check has not been run on a module. Several 31.0C1 checks were never done on a module: all four tuners and both knobs at once, every panel control and the frequency limits, SAVE and RECALL across a power cycle, backup then restore, and a long soak. If you try it, check the module reports 31.0C3, store and recall presets as usual, and report.

## Before you update

> [!WARNING]
> **Back up your presets first.** The update does not touch the preset flash page, but take a backup as you would before any firmware change. The image also writes one extra code page that Buchla's own update never writes.

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter with SiUtil or the Flash Programming Utility, an Atmel/Microchip JTAG tool, or any other JTAG/C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. The files are meant only for the firmware-card route or a device that stands in for the card.

Keep Buchla's 31.0b1, or the version you run today, on hand so you can go back.

## How to install

The full steps are in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/272e/31.0C3/INSTALL.md). In outline, with Buchla's USB Firmware Card:

1. Power off the 200e system. Connect the USB Firmware Card to your computer.
2. In Buchla's firmware utility, load `272Ev310b1_31.0C3.hex` onto the card. Wait for the card LED to finish.
3. Put the card in the 200e card slot.
4. Power on the system while holding the 272e's Remote button.
5. Wait one to two minutes for the module to program itself, then power-cycle normally.
6. Check the module announces **31.0C3** (hold Remote to see it).

A device that stands in for the card can serve `272Ev310b1_31.0C3.card.bin`, a 64 KB card image, and the steps from 4 on are the same. Compare downloads with `SHA256SUMS`.

Buchla's own guide describes the same procedure: card in, hold the module's remote switch while powering on, release after two or three seconds, and wait up to two minutes.

## Going back

Reflash Buchla's 31.0b1 the same way, or load [31.0C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/272e/31.0C1/INSTALL.md).
