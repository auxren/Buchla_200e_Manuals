# Stages and sequences

Each of the four sequencers plays a **sequence** of stages. The sequencer plays the stages in order and then stops or returns to the start, depending on the END and cycle markers and on any loops.

> [!NOTE]
> Buchla's 200e User's Guide describes 99 stages per sequence. The firmware stores **50 stages** per sequence (numbered 0 to 49 on the panel, or 1 to 50 with the experimental 30.7C6.1 option), and the stage select by CV covers 50 stages. This manual follows the firmware.

## What a stage stores

| Setting | Range | Notes |
|---|---|---|
| Voltage | 0.0 to 10.0 V in 0.1 V steps | Each 0.1 V is one semitone with an oscillator at 1.2 V per octave |
| Cents | 0 to 99 | A fine offset in millivolts added to the voltage. At 1.2 V per octave, 1 mV is one cent. |
| Interval | 1/64, 1/32, 1/16, 1/8, 1/4, 1/2, 1/1 | Default 1/4 |
| Dotted or triplet | normal, dotted, triplet | Dotted is x 1.5, triplet is x 2/3 |
| Duration (pulse) | none, trans, 1/4, 1/2, 3/4, x1 | See [Pulses and loops](05-pulses-and-loops.md) |
| End marker | none, end, cycle | See below |
| Loop begin and loop count | begin on or off; count 1 to 9 or A | See [Pulses and loops](05-pulses-and-loops.md#loops) |
| Sync next | on or off | See [Tempo and sync](04-tempo-and-sync.md#sync-next) |
| Zero interval | on or off | Skips the stage |

A new stage has a voltage of 0 and an interval of 1/4.

The sequence as a whole also stores a tempo (default 120 BPM), an init delay, a direction and a clock mode. See [Tempo and sync](04-tempo-and-sync.md).

### Editing the voltage

Turn **voltage** to set 0.0 to 10.0 V. Push it to edit the cents instead: the display blinks while you set the cents (the number of millivolts added), and pushing again returns to volts. The right decimal point of the display lights when a stage has a non-zero cents offset.

## Interval

Turn **interval** to choose the note value. Press the interval-modifier button once for dotted (the 1.5 LED lights) and again for triplet (the triplt LED lights); a third press returns to a plain note value.

The stage's length is its interval at the sequence's tempo; see [Tempo and sync](04-tempo-and-sync.md).

> [!IMPORTANT]
> **Needs verification:** whether editing a stage's interval while that sequence plays changes the length of the stage that is sounding. The firmware notes record that Buchla's 30.7 recomputes the running stage's length from the stage being edited, and the 30.7C3 fix covers the pulse button only. Check with the interval knob.

## Zero interval

Push the **interval** knob to enter a zero interval. The stage is then skipped, in either direction, and its CV and pulse are not output. The display shows "0". Pushing again restores the original interval. Turning the knob also clears it.

- If every stage in a sequence was zero interval, the module used to lock up until it was power-cycled. 30.7C1 and later give up after one pass. *New in 30.7C1.*
- A zero-interval stage never plays, so any END, loop or sync-next setting on it has no effect.

> [!IMPORTANT]
> **Needs verification:** what plays when every stage is zero interval in 30.7C6, and whether a stage you set to zero while it is playing finishes its interval.

## END and cycle

To end a sequence, press the yellow **END** button to set an "end" on the stage that should be the last one. To make the sequence repeat, set "cycle" instead (press again). A third press clears the marker.

| State | Behaviour |
|---|---|
| none | The sequence continues to the next stage |
| end | The sequence stops after this stage (in clock modes bA and JA it does not stop) |
| cycle | The sequence returns to the first stage after this stage |

In cycle mode the init delay is ignored, because the repeat is not a start. See [Tempo and sync](04-tempo-and-sync.md#init-delay).

A stage with both "end" and sync next does not start the next sequencer.

## Direction

Press **reverse** to play the sequence backwards. In reverse, the stages are played from the last toward the first, and at the first stage the sequence looks for a cycle stage and continues from there. Loops also run in reverse; see [Pulses and loops](05-pulses-and-loops.md#reverse).

Buchla's guide warns that reverse and sync next interact peculiarly. Use them together at your own risk.

## Start, stop and resume

Each sequencer starts and stops from the panel toggle, or from its "start" and "stop" jacks.

- A **start** with an init delay set resets the sequence to its first stage and starts it after the delay.
- A **start** with no init delay (the display shows dashes) starts the sequence at the stage it is on, without a reset.
- A **stop** halts the sequence at the current stage.

Starting also clears the sequencer's loop counters. *New in 30.7C3.*

> [!IMPORTANT]
> **Needs verification:** the guide ties "restart or continue" to whether an init delay is entered. The firmware has a separate stored start-input setting (restart or resume) whose link to the init delay display is not established. Check that a start restarts when the init delay is set, and continues when it shows dashes.

## Copying and clearing

COPY and CLEAR work in two stages: arm, choose, then confirm.

### Copying a sequence

1. Select the sequence to copy with its display/edit button.
2. Press **copy** so that its LED is on.
3. Press the display/edit button of the sequence to copy to. The copy LED blinks and the edit section shows the destination.
4. Press **copy** again to complete the copy.

### Copying stages

1. Press **copy** so that its LED blinks.
2. Touch the controls of the parameters you want to copy (the buttons or knobs of interval, voltage, duration, loop and so on). Their LEDs or displays blink.
3. Turn **stage #** to each destination stage and push it to copy to that stage. Holding it pushed while turning copies to a run of stages.
4. Press **copy** again to finish.

When a duration of zero is copied, all three duration LEDs blink. When the copied stage is neither dotted nor triplet, both the 1.5 and triplt LEDs blink, which shows the parameter is primed for copying.

### Clearing a sequence

1. Press **clear** so that it lights.
2. Press the display/edit button of the sequence to delete. The clear LED blinks.
3. Press **clear** again to complete it.

Clearing resets the sequence's parameters to their default values, with one exception: it does not clear the zero-interval setting of a stage.

> [!NOTE]
> Buchla's 200e User's Guide says clearing resets all parameters to their default values. The firmware clears only bits 0 to 5 of each stage's flags, so a stage that was zero interval stays zero interval after a CLEAR.

> [!IMPORTANT]
> **Needs verification:** that the stage COPY and CLEAR sequences above work as described. The firmware has a bulk copy for whole sequences, but the stage copy and the confirm steps come from the guide alone. Also check that CLEAR leaves zero-interval stages set.

## Random voltage fill

The firmware has a routine that fills a sequence with random voltages. It never fills the last stage (the 50th). This is as in Buchla's 30.7 and is not fixed.

> [!IMPORTANT]
> **Needs verification:** how the random fill is started from the panel. Buchla's guide does not describe it.
