# Firmware and updates

## Which firmware

| Build | Based on | Status |
|---|---|---|
| Buchla 30.5A | (stock) | Buchla's own build. |
| [30.5AC1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/210e/30.5AC1/RELEASE-NOTES.md) | 30.5A | Superseded by 30.5AC3. |
| [30.5AC3](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/210e/30.5AC3/RELEASE-NOTES.md) | 30.5A | Current community build, listed in the catalog. |

Everything not listed as a change is byte for byte Buchla's 30.5A. The version the module announces on the bus is Buchla's number, then C (a community build made with Claude) and a revision number, so it always says what it is based on.

An interim build, 30.5AC2, was never published. Go from 30.5AC1 straight to 30.5AC3.

## What changed in 30.5AC3

- **Encoders no longer skip off the limits.** *New in 30.5AC3.* See [Routing control voltages](03-routing-control-voltage.md#encoders-at-their-limits).
- **Bus Copy and Exchange are range-checked.** *New in 30.5AC3.* See [Presets, Remote Enable and the bus](06-presets-and-bus.md#copy-and-exchange-safety-notice).
- Carried over from 30.5AC1: fast encoder turns no longer drop steps or register a step the wrong way. The module used to be deaf to its encoders for part of each internal update cycle and while it redrew its display; now it listens all the time.

One change in feel: a turn is applied on the module's next pass through its main program, up to about 5 ms later, instead of at once. This is not expected to be noticeable. A step forward and a step back in the same few milliseconds cancel out.

> [!WARNING]
> **Test status:** 30.5AC3 is a release candidate. It is emulator-verified and independently reviewed, and it has **not been run on a module**. Neither the encoder-limit change nor the range check, nor anything fixed in 30.5AC1, is confirmed on hardware. Reports are welcome.

If you try it: after loading, check that the module reports 30.5AC3, recall and save presets as usual, turn each encoder to its limits, and watch that the display does not glitch while an encoder is turned quickly during bus traffic.

## Installing

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (a Silicon Labs USB Debug Adapter, an Atmel or Microchip JTAG tool, or any other JTAG or C2 programmer). Buchla locks the module's flash at the factory; those tools can only get past the lock by erasing the whole chip, which destroys the module's bootloader, factory tables, calibration and presets. Use the USB Firmware Card route, or a device that stands in for the card.

The full procedure is in [INSTALL.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/210e/30.5AC3/INSTALL.md). In outline:

1. Take a BACKUP of your presets and keep Buchla's own 30.5A on hand.
2. Power off the 200e system, load the `.hex` file onto the USB Firmware Card with Buchla's utility, and put the card in the module's card slot.
3. Power on while holding the module's firmware-load button (the Remote switch on most modules), and hold until the module's LEDs change.
4. Wait one to two minutes while the module programs itself, then power-cycle the system.
5. Check that the version announcement reads 30.5AC3.

Buchla's guide agrees in outline: shut down, insert the firmware card, hold the target module's Remote switch while turning the power on, release after two or three seconds, and wait up to two minutes. The guide says to read the software version by pressing and holding the Remote switch.

A 64 KB card image (`.card.bin`) is also provided for devices that stand in for the card.

## Going back

To return to 30.5AC1, load its files the same way. To return to stock, reflash Buchla's 30.5A the same way. The update writes exactly the flash areas Buchla's update writes, and it does not touch the preset bank.

The firmware-card image header still reads 30.5A. This is cosmetic: the module reports 30.5AC3.
