# Known issues

These are the open issues for 31.2C9. Items marked "unchanged" are Buchla's 31.2 behaviour that the community builds have not changed.

## Going back to 31.2C3 or earlier

- The memory for the Twisted or Original choice holds **752** changes in 31.2C9 (31.2C3: 1008), because the last 256 bytes of its area hold the eight calibration slots. A module that had already made more than 752 changes on 31.2C3 may forget its remembered mode when 31.2C9 loads and revert to what the first 752 entries say. This is very unlikely in practice. Hold SHAPE or TIMBRE at power-up to set it again.
- Going back from 31.2C9 to 31.2C3 with a full choice memory lets 31.2C3 append one more byte over the calibration slot area. That does not touch presets, but it can invalidate a calibration slot, so the module falls back to an older valid slot or to stock scaling. Calibration records and custom tables are ignored by 31.2C3.

## Timbre scan mode

- **Modulation oscillator pitch with a red memory bank timbre.** Buchla's code reads the red table's live index for the modulation oscillator's pitch. With scan mode on, that index is a scanned position from 1 to 5, so with a stored red a, b or c timbre the modulation oscillator's pitch can step when you enter and leave the mode, and a CV patched into the input behind it acts on pitch while the mode is on. The principal oscillator's pitch is unchanged. This was not changed, because the alternative costs more audio-interrupt time than the stock worst case allows.
- A scan passing between two tables can show one output step of up to about twice the local step, for one sample update (244 microseconds).
- A fade ends at most about 23 ms after the event that started it, and the scan holds still during a fade.
- Do the gesture after start-up. Holding TIMBRE at power-up selects the Original tables instead.
- If the second button of the gesture comes more than about 0.4 s after the first, the first button's own action happens. A MOD TYPE release steps the modulation destination by one, so tap it back.
- Emulator only: that SYNC with TIMBRE no longer enters the mode and that a MOD TYPE tap steps the destination as before.

## Bus receive hardening

- Hand-made frames with a wrong length or source, or slot numbers outside the 30-slot bank, are silently ignored, with no error reply. A frame split over two bus transactions is discarded.
- Copy and Exchange with slots inside the bank behave as in Buchla's 31.2, including when the source and destination ranges overlap. That case was not examined and is not changed.
- The range checks were verified in an emulator. The out-of-range frames themselves have not been sent to a 259e.
- A power loss during a preset SAVE, a calibration compaction or a custom-table write is not covered by any of these fixes.

## CV calibration and custom tables

- The calibration record and the table commands do nothing without a program that sends them. Whether a stored calibration makes pitch tracking better is established per module by whoever measures it; this release makes no claim.
- Eight commits fit. The ninth needs the compaction flag, which erases and rewrites the calibration page; a power loss in that window can make the module reinitialise its presets, the same exposure as the stock power-up calibration.
- Custom tables, their flash writes and the roughly quarter-second stall of a table commit were checked only in an emulator. The sender must pace table uploads.
- A preset stores timbre numbers, not tables.

## Order of the original tables

The three original tables per side are assigned to a, b and c in the order they sit in the module's memory. The original 259e may have numbered them differently.

## Knobs stop a little short of full scale

Buchla's 31.2 keeps a small dead band on each knob so that noise and direction reversals do not jitter the parameter. A side effect is that a knob swept upwards reads about 0.7 percent below its true position, so the very top of a parameter's range cannot be reached from below (sweeping down reaches the bottom exactly). Morph, for example, topped out at 4083 of 4095 in a live check. Unchanged, because changing it changes the knob feel.

## All 30 presets live in one flash block

Every SAVE (from the panel, over the bus or by a card RESTORE) rewrites the entire preset bank. A power loss during the save window loses all 30 presets, after which the module starts with a default bank. Unchanged. Keep a BACKUP of your bank. The stored mode choice, the calibration record and the table map do not use this mechanism.

## Card BACKUP and RESTORE waits

The card transfer routines still wait for the bus with no time limit, with the audio engine paused for the duration, as in 31.2. A wedged card during a transfer can still freeze the module. The hardware watchdog remains disabled, as in 31.2. Unchanged.

## Remote LED turns on by itself

After power-up or a preset recall, the first knob or button edit turns Remote Enable on if no preset manager has started polling. Unchanged.

## Holding REMOTE saves to preset 0

Holding REMOTE for about 0.4 s, when no preset manager is polling, saves the current settings into preset slot 0 and resets the module's bus connection. When a preset manager is polling, the same hold sends the version announcement instead. Unchanged.

## Attenuverter offset

Some owners report that turning a CV multiplier with nothing patched adds a small offset. This release does not change the stock power-up calibration.

## Bus pitch and the low octaves

- Notes played over the bus land flat of the ideal pitch: within about 7 cents above A3, growing to about 49 cents flat in the lowest octave (B0).
- The pitch law is coarse below about 110 Hz: neighbouring pitch values coincide, and the error is flat by up to 67 cents in the lowest octave.
- A bus note at or above the top of the range clamps to about 93 cents sharp of the note it should give.
- The module has no note-off, so notes latch.

All of these are firmware analysis, not measurements on a module.

## Version information

The module reports **31.2C9**. The firmware-card image header still reads 31.2 (cosmetic).

## Release candidate

31.2C9 was tested on one module and verified in an emulator. See the [release notes](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/259e/31.2C9/RELEASE-NOTES.md#test-status) for what was and was not run on hardware.
