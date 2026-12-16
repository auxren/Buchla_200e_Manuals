# Known issues

This chapter summarises, for players, what is not fixed or not yet checked in 30.1C2. The full list is in [KNOWN-ISSUES.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/227e/30.1C2/KNOWN-ISSUES.md).

## How much has been tested

30.1C2 is a pre-release, loaded on one module on 2026-11-04.

**Seen working on that module:** the version reads 30.1C2; pan mode works (judged by ear, not metered): hold a swirl button, the LED blinks, the rate input moves the signal between the outputs and the ampl input slows the movement; the pan state is saved by a preset store and comes back on recall; the preset bank read back identical before and after the load. A listening check for clicks from the blinking LED found none.

**Not checked on a module:**

- The voltage points of pan mode (0, 3.33, 6.67, 10 V) and how well the outputs separate there.
- How the two knobs behave along their travel.
- The slew times against the stated range of up to about 17 s.
- The 0.8 s hold time and the blink rate, timed with a clock.
- Behaviour on the other hardware variant of the module.
- Long use, with several inputs in pan mode and moving control voltages.
- The restore fix and the block-move and exchange range checks (emulator only).
- Buchla's own USB Firmware Card route.
- Switch bounce against the faster button check.

A result on your module that differs from this manual is a finding worth reporting.

## Pan mode limits

- **No manual pan.** Both knobs are attenuators, so you must patch a control voltage into the rate input to place a signal. See [Pan mode](04-pan-mode.md#the-knobs).
- **One swirl button at a time.** If two swirl buttons are pressed together, only one can enter pan mode.
- **Linear crossfade.** There is a level dip of about 6 dB on each side between neighbouring outputs.
- **Stepped position.** About 93 updates a second: fine for control voltages, not for audio-rate signals.
- **Blink restarts together** for all inputs in pan mode.

## Going back to 30.1 or 30.1C1 with pan presets

A preset that stores pan mode, given to Buchla's 30.1 or 30.1C1, plays as swirl, and its swirl button cannot switch it off until a preset without pan is recalled. This is expected from the code and has not been tried on a module. Before going back, take every input out of pan mode and re-store the presets you want to keep.

## Bus and presets

- An aborted RESTORE is silent to the preset manager. Read the bank back. See [Presets, backup and the bus](05-presets-and-bus.md#backup-and-restore).
- Overlapping block moves with the destination above the source still cascade.
- Some bus transfers wait with no time limit; a fault can hang the module until power-cycled.

## Buttons

Two buttons changing within the same few milliseconds: only the later one registers. Blips shorter than about 11 ms are ignored. A button that double-triggers is worth reporting, because switch bounce against the faster qualifier has not been measured. These are unchanged from Buchla's 30.1 apart from the 30.1C1 qualifier.

## Timing figures are calculated

The button, hold and blink timings follow from the processor clock (24.5 MHz, accurate to about 2 percent), as decoded from the firmware, not measured. An earlier assumption of 16 MHz was wrong and has been corrected in the release notes.
