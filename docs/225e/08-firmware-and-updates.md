# Firmware and updates

The 225e has two processors with two firmware files. Both community builds are based on Buchla's firmware and change only what the release notes list.

| Processor | Buchla base | Community build | Test status |
|---|---|---|---|
| MIDI (225E) | 30.9 | **30.9C2** (replaces 30.9C1) | release candidate; emulator-verified and independently reviewed; not yet run on hardware |
| Storage (225S) | 32.3 | **32.3C1** | release candidate; not yet run on hardware |

Release notes: [30.9C2](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/225e/30.9C2/RELEASE-NOTES.md), [32.3C1](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/225s/32.3C1/RELEASE-NOTES.md). Install steps: [225e 30.9C2 INSTALL](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/225e/30.9C2/INSTALL.md) and [225s 32.3C1 INSTALL](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/225s/32.3C1/INSTALL.md). Overview and safety notice: [firmware repository README](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/README.md).

## What changed

- **Both processors:** the encoder (data knob) could lose a click, more often on a worn encoder or when turned quickly. Fixed.
- **MIDI processor, from 30.9C1:** the first knob click after power-up, before any button press or bus message, could make the display restart its start-up. Fixed.
- **MIDI processor, 30.9C2:** *New in 30.9C2.* The bus Copy and Exchange commands are range-checked. See [Known issues](09-known-issues.md#copy-and-exchange-range-check).

Everything else is Buchla's own firmware, byte for byte.

## Each processor is loaded separately

The release files keep Buchla's names (`225Ev309...` for the MIDI processor, `225Sv323...` for the storage processor) because Buchla's firmware utility reads the module and version from the name. Each release is for one processor only and does not touch the other. Load one file per pass with the card, then check the version before loading the other.

> [!WARNING]
> **Never program the module's chip directly with a debug adapter** (Silicon Labs USB Debug Adapter, Atmel/Microchip JTAG, or any JTAG or C2 tool). Buchla locks the module's flash. Those tools can pass the lock only by erasing the whole chip, which destroys the bootloader, the factory tables and calibration, and the presets. Use the USB Firmware Card route, or a device that stands in for the card.

> [!WARNING]
> Take a backup of your presets first (a card backup, see [Memory card](05-preset-manager.md#memory-card)) and keep Buchla's own 30.9 and 32.3 files on hand to go back.

## Procedure (summary)

1. Power the 200e system off and connect the USB Firmware Card to your computer.
2. In Buchla's firmware utility load the `.hex` for the processor you are updating onto the card and wait for the card LED to finish.
3. Put the card in the 200e card slot.
4. Power on **while holding the DATA button**, as the release INSTALL files say for the 225e. Hold until the module's LEDs change.
5. Wait one to two minutes, then power-cycle normally.
6. Check the version reads 30.9C2 (MIDI) or 32.3C1 (storage). Hold the Remote Enable button for the MIDI processor; use the Preset Manager's select switch for the storage processor, per the guide.

> [!NOTE]
> Buchla's 200e User's Guide describes a general update by holding the target module's Remote Enable switch (or its substitute) while powering on, for two or three seconds, with the update taking up to two minutes. For the 225e the community INSTALL files say to hold DATA. Follow the INSTALL files. The card image headers still read 30.9 and 32.3; that is cosmetic and the modules report their real versions.

> [!IMPORTANT]
> **Needs verification:** how the module decides which processor receives the card's file when both processors share the DATA button. The INSTALL files state only that each release is for one file and does not touch the other.

## Going back

Reflash Buchla's own 30.9 or 32.3 the same way. From 30.9C2 you can also return to 30.9C1 using its folder.
