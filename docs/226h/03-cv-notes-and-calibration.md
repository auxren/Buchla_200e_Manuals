# CV inputs, notes and calibration

## From voltage to note

Each of the six pitch inputs is measured with a 12-bit converter. The firmware applies a per-input gain (see below), clamps the result to the converter's top value, then looks it up in a fixed table of 100 note windows. Each window is 41 converter counts wide, which corresponds to 0.1 V, so the module follows **1.2 V per octave** (0.1 V per semitone) over a **0 to 10 V** range. A voltage outside every window gives no note.

The true width of a semitone would be 40.96 counts, so the compiled table is very slightly wide: toward the top of the range the error reaches about 4 counts, roughly a tenth of a semitone. The gain trim can absorb that. This comes from firmware analysis only.

> [!IMPORTANT]
> **Needs verification:** how the table index relates to the MIDI note number sent (the octave offset), what happens to a note when its CV moves between windows while the gate is high, and how the six gate inputs pair with the six CV inputs. These were not traced.

## Controller values

The firmware also takes values from the converter, scales them to seven bits and sends them through a change filter as controller values. Which inputs these are, which controller numbers are used and how this relates to the six pitch inputs are not established.

> [!IMPORTANT]
> **Needs verification:** whether the 226h sends controller messages at all in normal use, and from which jacks.

## Calibrating the gains

The 226h stores **six gain values**, one per pitch input, in flash. Each is a multiplier with 1.0000 as the default (stored as 10000). The corrected CV is the converter reading multiplied by that gain. There is no offset term.

According to the firmware analysis, a calibration mode exists:

1. A button gesture switches calibration mode on. A 200 ms timer starts at that moment.
2. The encoder selects one of the six channels (0 to 5).
3. After a button press toggles to adjust mode, the encoder changes that channel's gain. A coarse step is 1 percent, a fine step is 0.01 percent, and a short or long press of a button switches between them.
4. You feed a known CV and adjust until the right note appears.
5. A second press of the same gesture saves all six gains to flash and leaves calibration mode.

> [!IMPORTANT]
> **Needs verification:** all of this was read from the firmware, with the roles of the buttons inferred and no display or LED feedback traced. Which physical buttons do these things, what the LEDs show in calibration mode, and whether the saved values take effect immediately are unknown. Do not rely on these steps without testing on a module you can afford to reflash.

### Idle-level capture at power-up

If the first button (pin 4 in the analysis) is held while the module powers up, the firmware waits about 100 ms, reads the converter 25 times and stores the highest reading seen on six channels. The stored values are not used anywhere in Buchla's 30.1: the firmware analysis found nothing that reads them. Treat this as inert.

## Does a firmware update keep the gains?

The gains share a flash block (at the top of flash) with the 30 presets. The firmware analysis found that Buchla's hex file contains zeros over that block, which the firmware reads as "not initialised" and resets to defaults on first boot, and that Buchla's own update tool erases the chip first. The community release notes, on the other hand, say the update does not touch the preset bank.

> [!WARNING]
> Write down your six gain settings and take a preset BACKUP before any firmware change. Whether gains and presets survive a load has not been tested on a module, and the two sources disagree.
