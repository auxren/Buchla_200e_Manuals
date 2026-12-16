# Time and MIDI clock

## Stage time

Each stage's time comes from its small pot, scaled by the stage's time range, optionally quantized, and optionally replaced or scaled by an external voltage. See [Editing stages](03-editing-stages.md). The module also uses the time pot as a third control voltage that appears on an output.

The firmware keeps a time ramp for each stage that restarts when a new stage begins. A stage with time 0 jumps directly to its new level; a stage with a longer time moves toward it.

## Synchronizing to MIDI clock

The 250e can follow MIDI clock sent through a **225e**. You choose this stage by stage:

1. Set the stage's time range to the **fourth (blank) value**.
2. Set the small time knob to one of seven clock divisions.

Modes that count time down (advance, sustain and enable) then wait for the right number of MIDI clock ticks before moving on. The guide lists the seven divisions:

| Knob position | Division |
|---|---|
| 1 | thirty-second note |
| 2 | sixteenth-note triplet |
| 3 | sixteenth note |
| 4 | eighth-note triplet |
| 5 | eighth note |
| 6 | quarter-note triplet |
| 7 | quarter note |

The firmware confirms seven divisions: it holds a table of 24, 16, 12, 8, 6, 4 and 3 MIDI clock ticks, which at 24 ticks per quarter note is the same set of seven note values. The firmware notes do not say which table entry is on which knob position, so the order above is the guide's.

### Start and stop

If **stage 1** is set to use MIDI clock, MIDI start and stop are obeyed. On a MIDI start the module immediately resets to stage 1 for playback. *Guide only.*

### What the time controls do under MIDI clock

When a stage uses MIDI clock, the time multiplier knob and any external voltage do not change the clock division. They still change the interpolation time between stages. *Guide only.*

> [!IMPORTANT]
> **Needs verification:** the MIDI clock behaviour, since the firmware notes only confirm the division table: the reset to stage 1 on MIDI start, the stop behaviour, and the effect of the time knob under MIDI clock.
