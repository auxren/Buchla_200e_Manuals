# Firmware and updates

## Which firmware to run

| Build | Status |
|---|---|
| Buchla 30.5 | Buchla's earlier release (from buchla.com) |
| Buchla 30.6b1 | A Buchla beta (2019-06-04). The base of the community builds |
| 30.6C1 | Superseded by 30.6C2 |
| **30.6C2** | **Current.** Release candidate. Emulator-verified and independently reviewed, **not yet run on a module** |

Both community builds are listed in the community catalog. This manual describes 30.6C2. The module reports its version as **30.6C2**.

## Version history

Version numbers are Buchla's version, then `C` for a community build, then a revision number.

| Version | What it added |
|---|---|
| [30.6C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/250e/30.6C1/RELEASE-NOTES.md) | The encoder is read about every 0.5 ms instead of every 5.35 ms, so fast turns no longer skip steps or run backwards |
| [30.6C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/250e/30.6C2/RELEASE-NOTES.md) | Range check on the bus Copy and Exchange commands |

Everything else is byte-for-byte Buchla's 30.6b1. The fixed-bugs list for the current build is [FIXED-BUGS.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/250e/30.6C2/FIXED-BUGS.md).

### The encoder fix (30.6C1)

Buchla's firmware looked at the encoder about every 5.35 ms. If the knob moved two or more positions in that time the module could not tell which way it went, so it dropped those steps, and three positions at once looked like one step the wrong way. The loss began around 190 encoder positions per second and got worse. The new build looks about every 0.5 ms. In lab checks every step arrived, in both directions, at up to about 1,900 positions per second, well beyond what a hand can do. The feel of a slow turn, the step size of one step per detent and the button handling are unchanged. *New in 30.6C1.*

### The Copy and Exchange check (30.6C2)

See [Presets, backup and the bus](08-presets-and-bus.md#copy-and-exchange-safety-notice). *New in 30.6C2.*

## Before you update

> [!WARNING]
> **Back up your presets first.** The 30.6C2 update does not touch the preset bank, but take a BACKUP before any firmware change, as you would for any module.

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter with SiUtil or the Flash Programming Utility, an Atmel/Microchip JTAG tool, or any other JTAG/C2 programmer). Buchla locks the module's flash at the factory. Those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, its factory tables and calibration, and its presets. The files are meant only for the USB Firmware Card route or a device that stands in for the card.

Keep Buchla's own 250e firmware (30.5 or 30.6b1) on hand so you can go back. This release candidate has not been run on a module, so flash it only if you can reflash the module if something is wrong. Do not flash while the 200e system is under power if your tool warns you not to.

## How to install

The full steps are in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/250e/30.6C2/INSTALL.md). In outline, with Buchla's USB Firmware Card:

1. Power off the 200e system and connect the card to your computer.
2. In Buchla's firmware utility, load `250Ev306b1_30.6C2.hex` onto the card.
3. Put the card in the 200e card slot.
4. Power on the system **while holding the 250e's Remote Enable button**. Keep holding until the module's LEDs change. Buchla's guide says to release after two or three seconds.
5. Wait one to two minutes for the module to program itself, then power-cycle the system normally.
6. With a preset manager polling, hold Remote Enable and check the module announces **30.6C2**. Also compare the file's sha256 with `SHA256SUMS`.

A device that stands in for the card can serve `250Ev306b1_30.6C2.card.bin`, a 64 KB card image. A Xenomorpher in firmware-card mode can do this. The card image's header still shows 30.6b1; that is cosmetic.

The update writes only flash that Buchla's own update also writes, plus a small addition in the last flash page that Buchla's own update already writes.

## After you update

Check that the module reports 30.6C2, then recall and store presets as usual. If you can send bus frames, send one Copy inside the bank (for example slot 0 to slot 1), which should copy, and one out of range (for example first 0, last 0, destination 30), which should change nothing. Reports are welcome.

## Going back

To return to 30.6C1, load the files from its [folder](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/250e/30.6C1/INSTALL.md) the same way. To return to stock, reflash Buchla's own firmware, loading its `.hex` on the card and powering on while holding Remote Enable.
