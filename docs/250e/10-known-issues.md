# Known issues

This chapter summarises, for players, what is not fixed or not yet checked in 30.6C2. The full list is in [KNOWN-ISSUES.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/250e/30.6C2/KNOWN-ISSUES.md).

## How much has been tested

30.6C2 is a release candidate. It is emulator-verified and independently reviewed, and **has not been run on a module**. In the emulator, Copy and Exchange commands with out-of-range slot numbers were sent in large numbers, including every combination of the three slot numbers. Each was ignored with no flash write, while 30.6C1 wrote outside the bank or never returned. Commands inside the bank wrote the same data in the same order as 30.6C1.

The encoder fix and the range check are both unconfirmed on hardware until someone tries them. A result on your module that differs from what this manual says is a finding worth reporting.

## Encoder

- **Contact bounce.** Reading the encoder more often also lets the module see electrical bounce of the contacts. A bounce on the edge of a detent normally nets out, but it can show as a brief flicker of the stage cursor during a slow single-detent turn. If you see it, report it with the encoder's make if known.
- **Blind during saves and card transfers.** While the module writes a preset or runs a card BACKUP or RESTORE, it cannot read the encoder. Turning the knob then still loses steps. This is unchanged from Buchla's firmware.

## Stage select jitter

The CV stage select has no hysteresis and no filtering. A control voltage resting on the boundary between two stages can flicker, restarting the stage ramp and firing the pulses each time. See [CV stage select](07-cv-stage-select.md#continuous-mode).

## Strobe mode pulses

In strobed stage select, the pulses fire on every strobe, whether or not the stage changed, about 24 ms late. Strobes faster than about 40 Hz are ignored. See [CV stage select](07-cv-stage-select.md#strobed-mode).

## Behaviour that is unchanged from Buchla's 30.6b1

- **Panel freeze on a silent bus.** If another device on the 200e bus stops answering while the module is waiting for it, the module can hang with dead knobs and buttons until a power cycle.
- **Card BACKUP and RESTORE wait with no time limit,** and the module's other activity is paused. A card that stops responding mid-transfer can freeze the module.
- **Short button taps are ignored.** Buttons are debounced over a few milliseconds, and the long-press button over about 30 ms. A tap shorter than that is lost.
- **A damaged bus frame that still looks like a valid in-range Copy or Exchange** is still carried out, and a Copy whose destination overlaps its source inside the bank is still accepted.
- **30.6b1 is a Buchla beta.** Beyond the encoder fix and the range check, the community builds contain exactly what that beta contains.

## Octave switching

No octave control or octave voltage could be identified in the firmware. A user report of an "octave switching" problem is not explained by the code. The nearest feature is the per-output voltage range, which the analysis found to decode cleanly. If you see a range problem, note which control you changed, whether the error is a fixed offset, a scale error or a jump at the top of a range, and whether it appeared after a preset recall.

## Version information

The module reports **30.6C2**. The firmware-card image header still reads 30.6b1.

## Reporting

Please report: the version after loading (30.6C2); that presets store and recall as usual; and, if you can send bus frames, that an in-range Copy copies and an out-of-range one changes nothing.
