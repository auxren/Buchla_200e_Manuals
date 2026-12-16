# Curve shapes: LIN, LOG and EXP

*New in 30.6C3.* Buchla's 281e draws every stage as a straight line. The community firmware gives each generator a choice of three shapes without any new controls.

| Shape | Rise | Fall | Character |
|---|---|---|---|
| LIN | Straight | Straight | The same as Buchla's firmware and 30.6C1 |
| LOG | Fast, then slow | Fast, then slow | Like a capacitor charging and discharging: the analog-style envelope |
| EXP | Slow, then fast | Slow, then fast | Snappy and percussive |

One shape applies to both the rise and the fall of a generator. Only the contour changes. The stage time is the time the knobs and CV set, and both ends of every stage reach the same 0 and 10 V levels as LIN. Triggers, gates, quadrature, the pulse outputs and the bus behave as before.

## Choosing a shape

Hold a generator's **mode button**. After about one second the shape steps LIN, then LOG, then EXP, then LIN again, and it steps again for each further second you hold. Release when the mode light shows the shape you want. A release after a shape step does not change the mode.

- A press shorter than a second is a tap. It steps the mode and never changes the shape.
- In off mode there is no shape and no light, and holding the button does nothing. The shape returns when a tap leaves off mode.
- You can hold both mode buttons of a pair at once. Each changes its own generator.

> [!NOTE]
> Taps now act when you release the button, not when you press it, so mode changes feel slightly later than on Buchla's firmware.

## Reading the shape from the mode light

| Shape | Mode light |
|---|---|
| LIN | Steady |
| LOG | Slow blink: 1 s on, 1 s off |
| EXP | Fast blink: 0.2 s on, 0.2 s off (2.5 per second) |

The blinks on one processor come from the same clock, so a LOG light comes on a tenth of a second after an EXP light on the same pair. The two processors run their own clocks and drift apart. While a preset is being saved, the blink pauses for a moment and then carries on.

## No clicks

If a stage turns round part-way, for example a gate released in the middle of a rise or a retrigger during a fall, the new stage starts from the level already reached, on its own curve. The output does not jump; only its slope turns. Changing the shape of a running generator does not make it jump either.

Because the stage follows the level actually reached, a LOG rise released at half its time is at about 75 %, and the fall then takes about 87 % of the full fall time.

## Shapes in presets

The shape is saved with the preset by panel save, bus SAVE, BACKUP and RESTORE. Presets made on 30.6 or 30.6C1 load as LIN.

> [!WARNING]
> **Older firmware misreads a preset saved with LOG or EXP.** On 30.6C1 or Buchla's firmware that generator's mode light stays dark, it stops cycling and sustaining, and its mode button needs about 240 presses to come back to a normal mode. Set shapes back to LIN and save before going back. See [the rollback caveat](07-firmware-and-updates.md#going-back-set-shapes-to-lin-first).

## What was tested

On one module with 30.6C3, the curves of both processors followed their shape to about 0.01 % of full scale, and changing a channel from LIN to LOG or EXP left its stage times unchanged to within 0.04 %. Shape changes on running envelopes and gate releases half-way up a LOG rise were free of clicks. A BACKUP and RESTORE of shaped presets was checked in the lab only on 30.6C3 (see [Known issues](08-known-issues.md#not-checked-on-a-module)).

LOG and EXP cost the module a little extra time. Actions from the panel or the bus can start a few microseconds later than on LIN, which is inaudible and less than the module's own timing jitter.
