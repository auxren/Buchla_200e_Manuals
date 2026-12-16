# Morphing and playing

Morphing moves the filter through its stages. There are two ways to control it: the **control voltage input** selects a stage directly, or the stages advance by themselves, by time or by pulse.

## Stage times

If the control-voltage mode is not chosen, the stages advance on their own. Each stage has a time from .01 to 10 seconds. The module moves to the next stage when the time is up, so the filter glides (or jumps, per field) through the sequence.

To set a time: choose the stage with the edit select switch, then enter a value in the T field.

The voltage applied to the morph input then scales all the stage times by a factor from 1 to 10.

> [!IMPORTANT]
> **Needs verification:** the stage-time scaling by the morph input (guide only). The firmware has the 42-step time table (confirming .01 to 10) but the notes do not decode the scaling.

## Stage modes

The centre field on the bottom line chooses how a stage hands over to the next. The firmware contains all six words.

| Word | What the guide says it does |
|---|---|
| Free | The stages advance automatically by their times, once through. |
| Cycl | As Free, but loops back to the first stage after the last. |
| Enbl | A stage advances only while an applied pulse is high. The stage time is extended until the pulse goes high. |
| Sust | The opposite of Enbl: advances only on a low pulse, and is held while the pulse is high. |
| Puls | The morphing stops unconditionally at this stage until a pulse advances it immediately to the next stage. |
| Stop | As Puls, but the pulse sends it to the first stage. |

> [!IMPORTANT]
> **Needs verification:** the behaviour of each mode on real hardware (guide only). The firmware analysis confirms the six words are in the program but does not describe what each does. Check, in particular, Enbl and Sust, which the guide describes in opposite senses, and whether the pulse input needs a pulse or a level.

## Control voltage select

Entering **control voltage** in the bottom line of the display makes the morph input select the stage directly. The display shows **Cntrl Vltge** for all stages in this mode. In this mode pulses are disabled.

The module reads the control voltage roughly every 4.5 milliseconds. The stage chosen follows the voltage, and the filter glides between the neighbouring stage settings as the voltage moves between them, so a slowly changing voltage morphs smoothly.

> [!NOTE]
> Buchla's 200e User's Guide says the selected number of stages is spread over the 10 volt range. The firmware divides the input range into **eight fixed windows**, whatever number of stages you use. With 4096 counts across the range, each window is 511 counts, so the full range is shared among eight stages and not the number you set. If you use fewer stages, the upper part of the range selects stages that do not exist. This is the behaviour of Buchla's own 30.1 and of earlier versions back to v12. The voltage corresponding to each window is inferred from the usual scaling and is not measured.

Two further details, both from the firmware:

- A voltage close to **0 V selects no stage**. The first part of the first window (up to about 256 counts) lights no stage, and the filter is morphing toward settings that are not a stage record. The firmware authors considered this a deliberate feature carried over from earlier versions.
- The very top of the range (the last few counts) falls back to the sound of the previous stage while the LED stays on the last stage.

> [!WARNING]
> A control voltage that falls quickly across several stages (a sequencer stepping from stage 6 down to stage 1, for example) can briefly select a stage in between, because the voltage is read once every 4.5 ms with no smoothing. You may see a stray stage LED and hear a short blip. This is in Buchla's 30.1 and is not fixed in 30.1C2. See [Known issues](07-known-issues.md).

## Playing

The green switch toggles play mode; the green ninth LED shows it. While playing, you can edit stages and hear the effect.

> [!IMPORTANT]
> **Needs verification:** how the module starts and ends play with each stage mode, and whether the green switch also restarts the sequence from stage 1. The firmware analysis notes a key that stops the stage-advance and returns to the first stage, which may be the play switch, but the key is not identified.
