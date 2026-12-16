# Known issues

This chapter summarises, for players, what is not fixed or not yet checked in 30.1C2. The full list is in [KNOWN-ISSUES.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/291e/30.1C2/KNOWN-ISSUES.md).

## How much has been tested

30.1C2 is a release candidate. It has been **emulator-verified and independently reviewed, but not run on a module**. The key, display and bus time limits from 30.1C1 and the Copy/Exchange range check are unconfirmed on hardware until someone tries them.

If you try it, check after loading that the module reports **30.1C2**, that you can recall and save presets as usual, and (with Remote on) that a Copy inside the bank, such as slot 0 to slot 1, works. Reports are welcome.

## Behaviour that is unchanged from Buchla's 30.1

- **Key presses can wait** a short time (up to a bit over half a millisecond, longer while the display is updating) before they are read. Only hangs were fixed, not response time.
- **Some other bus waits and the hardware watchdog** are as in Buchla's 30.1. The watchdog is off.
- **A full key buffer drops new presses** until the module reads some. This replaces the old behaviour, where everything was lost at once.
- **The time limits** (half a millisecond, about 3 ms, about 15 ms) come from reading the code and the module's clock setup and were not measured on a module.
- **The 3 ms display limit** is only a thin margin over the display's slowest command, so a slow display may still be affected. This is a lab estimate.
- **A Copy that overlaps itself inside the bank**, and a damaged frame that looks like a valid in-range Copy or Exchange, are still carried out.
- **Stray stages under control voltage.** A voltage that falls fast across several stages can select one in between for about 4.5 ms (see [Morphing and playing](04-morphing-and-playing.md#control-voltage-select)).
- **Window width is fixed at eight stages.** Control-voltage selection uses eight equal windows whatever number of stages you use.
- **Voltage near 0 V selects no stage.**
