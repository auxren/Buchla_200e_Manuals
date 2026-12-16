# Calibration

The 259e has two separate calibrations:

1. The **stock power-up calibration**, from Buchla, done at the panel.
2. *New in 31.2C9:* a **user CV calibration of the two pitch inputs**, stored by a measuring program over the bus.

> [!NOTE]
> Both calibrations write to the same flash page that holds the module's other calibration data and the preset initialisation markers. That page is not part of the preset bank, and a firmware update does not touch it.

## The stock power-up calibration

Buchla's guide calls this "potentiometer calibration". It says the procedure is generally unneeded, and that it removes a slight dependency of frequency on knob setting for the F.M. modulation knobs and the CV multiplier knobs. If you think the multiplier knobs are not tracking correctly, you can run it. The guide's procedure:

1. Turn all knobs fully counter-clockwise, except the principal oscillator pitch, which is set to 220.
2. Hold the "midi sync" button (the SYNC button) while you power on.
3. Keep holding for 5 seconds, then release.
4. A constant tone sounds. After a few seconds there is a brief drop in the sound, which means calibration has succeeded.

What the firmware does when SYNC is held through power-up (with no other button held, and it was the only button held since start): after the button has been held for about 0.4 s, it reads the module's CV inputs, computes seven correction values and writes them to its calibration page. It then waits twice, for about 1.4 s each, and during the second wait the audio and the bus are dead. Afterwards the multiplier knobs use those values to cancel the offset of their CV paths.

> [!NOTE]
> The guide says to hold for 5 seconds; the firmware starts the calibration after about 0.4 s. Holding for the full 5 seconds still works, but the calibration begins earlier than the guide says. The knob positions in the guide's procedure could not be checked against the firmware, which reads the CV inputs without naming which knob positions it expects.

> [!WARNING]
> The calibration erases and rewrites the calibration page. A power cut during the rewrite can make the module reinitialise its presets. Back up your presets first, and do not switch the system off during the procedure. This is Buchla's design and is unchanged.

Some owners report that turning a CV multiplier (for example MORPH) with nothing patched adds a small offset. The multiplier works on the CV minus the stored calibration, so a stale or default calibration leaves a residual. Re-running the stock calibration is what the guide suggests.

## CV calibration of the pitch inputs (31.2C9)

The pitch CV paths of the 259e are scaled by fixed values built into the firmware. 31.2C9 lets a program on the bus store a **gain and an offset for each of the two pitch inputs**, the principal pitch input and the modulation pitch input. With a valid stored record, both inputs use the stored gain and offset instead of the built-in scaling. Without one, the pitch paths behave exactly as in 31.2C3.

> [!WARNING]
> This is a tool for the owner who has measured their module. It does nothing without a program that sends it a record, and this release makes **no claim** that a stored calibration makes pitch tracking better on any module. Whether it does is established per module by whoever measures it.

### What you need

- A program that measures the module and sends the record. The release notes name the 200e Bus Buccaneer with a Xenomorpher; the Xenomorpher's Cal Routine has a "259e" target for this.
- A patch from the Xenomorpher's output to the pitch input, and from the module's oscillator output back to the Xenomorpher's input so that it can count frequency.
- A current backup of your presets.

### How it works

The program drives the pitch input with known voltages, reads the module's raw pitch readings over the bus, and fits a straight line so that the module's pitch rises at the target scale. The fit assumes **1.2 V per octave**, with 0 V mapping to the bottom of the range. It then stores the gain and offset over the bus in a **record** of 30 bytes, which includes a check value. The module accepts a record only when its checks pass.

With a valid record the module computes, for each input, the raw reading times the gain, plus the offset, limited to the legal range.

- The record is checked at power-up. A damaged record is ignored; if there are several, the newest valid one wins.
- With a valid record, the power-up SYNC calibration above **no longer affects pitch**. It still affects the other CV paths.
- A firmware update does not erase the record, and 31.2C3 and earlier builds ignore it.
- The module reports the record's status over the bus, and the program can read the stored record back. A fault in 31.2C4 made that read-back wrong; it was fixed in 31.2C5 and checked on a module, so a program should require 31.2C5 or later (so 31.2C9 is fine).

### Eight commits

The module has **eight slots** for records. A commit writes into the next unused slot byte by byte and never erases the page, so a power cut cannot blank the area that holds the preset-initialisation markers. A record equal to the active one is not written again.

After the eighth commit, the module **refuses a ninth** unless the sending program sets a compaction flag. Compaction rewrites the whole calibration page and is the only way the record area is erased. It briefly blanks the page, the audio drops out, and a power cut in that window can make the module reinitialise its presets, the same exposure as the stock power-up calibration.

> [!WARNING]
> Allow compaction only after a fresh preset backup, and only if you are present and sure the power will stay on. The program should ask you to confirm.

### Bench observations

The maintainer measured one module's principal pitch input against a frequency counter, with an earlier stored record active, before this release. The input tracked about 0.8237 octaves per volt, which is 1.214 V per octave, about 13.8 cents flat per octave; going up and down agreed within about 0.2 cent. The measurement did not check the module without a record, and the modulation pitch input could not be validated the same way (its frequency fell as the voltage rose, which may be due, unverified, to its CV passing through a centre-zero multiplier). These figures are from one module on one occasion. They suggest that the earlier record's gain, fitted on an assumed 4096 counts per octave, was about 1.2 percent short on that module; they are not a specification.

> [!IMPORTANT]
> **Needs verification:** how well a stored record makes the principal and modulation pitch inputs track over several octaves on your module, and the correct way to use the modulation input's record when its multiplier is not at full.

> [!NOTE]
> Buchla's guide has no calibration of the pitch inputs by a stored record. It is a community addition.
