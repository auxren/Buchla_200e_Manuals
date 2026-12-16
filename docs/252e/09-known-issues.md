# Known issues

This chapter summarises, for players, what is not fixed or not yet checked in 30.2C2. The full list is in [KNOWN-ISSUES.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/252e/30.2C2/KNOWN-ISSUES.md).

## How much has been tested

30.2C2 is a release candidate that has been checked in an emulator and reviewed independently. **It has not been run on a module.** The range check on bus Copy and Exchange, and the knob and button fixes of 30.2C1, are unconfirmed on hardware until someone tries them. A result on your module that differs from what this manual says is a finding worth reporting.

## Bugs in Buchla's 30.2 that are not fixed

- **A very hard spin is thinned out, and can step the wrong way.** The fix keeps knobs working during a fast spin, but a spin faster than about 140 steps per second delivers roughly 140 to 215 steps per second. With worn or noisy contacts, an extremely fast flick can also produce an occasional step in the wrong direction. Normal turning is unaffected.
- **Two knobs together** still share one reader, so each loses some steps, though fewer than before.
- **Most buttons have no debounce.** Fifteen of the 21 panel buttons act on every contact change. Their actions toggle, so a bounce can cancel a tap, and on the hold buttons a bounce can trigger the short-press action early.
- **Waits on the bus.** Several bus transfers wait with no time limit, and the hardware watchdog is off. A stuck bus can freeze the module until power-cycle.
- **Long operations drop events.** Preset SAVE and BACKUP can drop panel events while they run, and can make a running rhythm hiccup.
- **Copy and Exchange check.** Only slot numbers are checked; see [Presets, backup and the bus](07-presets-and-bus.md#copy-and-exchange-safety-notice).
- **Tap of Remote Enable overwrites a preset** when no preset manager is present (changed only in the unlisted 30.2C3).

## Version information

The module reports **30.2C2**. The firmware-card image header still reads 30.2; that is cosmetic.

## Things this manual could not confirm

The firmware evidence for the 252e covers its knob and button handling, not the ring engine, clocks, Euclidean generator or MIDI functions. Those chapters follow Buchla's guide and carry **Needs verification** notes where the guide leaves something open. If your module behaves differently from the guide, please report it.
