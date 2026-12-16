# Known issues

These apply to 30.1C2 and are unchanged from Buchla's 30.1 unless stated. The [release notes](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/226h/30.1C2/KNOWN-ISSUES.md) hold the full list.

## Not run on hardware

30.1C2 is emulator-verified and independently reviewed but has not been run on a module. The encoder fix and the range check are unconfirmed on hardware until someone tries them.

## Encoder

- On a very fast flick, or when the encoder's two signals follow each other closely, a step can be counted in the wrong direction. Contact bounce at around 100 steps per second can swap some lost steps for wrong-direction ones. At normal speed this does not happen.
- With the fix, every step is counted up to about 200 steps per second on clean contacts, and most up to about 300. *New in 30.1C1.*
- The behaviour was worked out from the firmware; the encoder itself was not measured. If your unit counts a different number of steps per click than before, go back to Buchla's 30.1 and report it.

## Buttons

The two buttons share one debounce state and a long lockout, so a second button pressed soon after the first can be ignored.

## Bus waits and the event queue

Some bus transfers wait with no time limit and the hardware watchdog is off, so a stuck bus can freeze the module until power-cycle. The event queue can silently drop events if the main program stalls for more than about 30 ms.

## Copy and Exchange check

Only the slot numbers are checked. See [Presets, backup and the bus](04-presets-and-bus.md#copy-and-exchange).

## Gate captures

The firmware analysis found that the six gate captures are stored in three separate steps without protection. A second edge on the same input in that short window can be overwritten or lost. This is an analysis finding, not an observed fault.

## Gains and updates

Gains and presets may be reset by a firmware update. See [Calibration](03-cv-notes-and-calibration.md#does-a-firmware-update-keep-the-gains).
