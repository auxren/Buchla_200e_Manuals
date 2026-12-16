# Editing stages

## The pots always work

Each stage has a pot for voltage 1 or 2 and a smaller pot for time. Turn the knob belonging to a stage and its stored value changes. You do not have to be in edit mode to do this. Edit mode is needed to change ranges, quantizing, external inputs, pulses, advance modes and loops.


## Entering edit mode

1. Press the **Edit** switch.
2. Turn the **centre knob** to select the stage.
3. Choose the settings for that stage: the time range (one of three), the voltage range (one of six), and which voltage (1 or 2) you are working on.

> [!IMPORTANT]
> **Needs verification:** how edit mode is left, and what the stage display shows while the centre knob moves the stage. The guide does not say.

### The encoder

The 250e has one rotary encoder. With edit mode off, turning it moves a stage cursor around the 16 stages and it wraps. With edit mode on, it changes a field of the current stage (such as a loop count or a range). The firmware has these two behaviours; that the switch between them is the panel Edit mode is an inference. In 30.6C1 and 30.6C2 the encoder is read about every 0.5 ms, so fast turns no longer lose steps. *New in 30.6C1.* See [Firmware and updates](09-firmware-and-updates.md).

## Ranges

- **Time range**: one of three ranges per stage. A fourth, blank range selects MIDI clock timing (see [Time and MIDI clock](05-time-and-midi-clock.md)). *Guide only.*
- **Voltage range**: one of six ranges per stage, chosen separately for each voltage. *Guide only for the count; the firmware does find six scale codes per output, five adjacent windows and one full-range code, so the guide's number is plausible.*

The firmware shows the five windows each as about 2 V wide if the output stage spans 10 V (an unmeasured hypothesis). A stage's voltage therefore moves its output within a window, and the range selects which window. Treat the exact voltage spans as unverified until you measure them.

> [!IMPORTANT]
> **Needs verification:** the voltage spans of the six ranges at the output jacks, measured with a meter.

## Quantizing

Each voltage and the time can be quantized. The guide gives the grid:

- Voltage: in steps of 0.1 V.
- Time: in binary rhythmic steps of 0.01, 0.02, 0.04, 0.08, 0.16, 0.32, 0.64, 1.28, 2.56 and 5.12.

A red **quantize LED** warns you that the pot sits very close to the edge between two quantize steps, where a small change can flip the value. Turn the pot a little until the LED is green.

> [!IMPORTANT]
> **Needs verification:** quantizing. The firmware analysis found no scale or semitone table and no quantize arithmetic it could identify, and it did not examine the 0.1 V and binary-time grids. The guide's figures are not confirmed by the firmware work.

## External control voltages

A stage can take its time, voltage, or both from an external voltage input, instead of the pot.

1. In edit mode, choose the stage with the centre knob.
2. Switch on the time and/or voltage external-input switch for that stage. If you chose voltage, be sure the right voltage (1 or 2) is selected.
3. The stage pots now choose which of four inputs the stage uses. The guide says to follow the scheme of stage 1.

The guide describes scaling for a time input: an external voltage scales time from half to twice, and a dedicated pot adds fixed scaling from a quarter to four times.

A global **fix** control turns the external inputs off and stores the present values as if you had set them with the knobs.

> [!NOTE]
> Everything in this section is **guide only**; the firmware notes do not cover external-input selection.

## Programming adjacent stages quickly

To give several adjacent stages the same setting of a switch, hold the switch while you turn the edit knob through the stages. Each stage you pass takes the switch's value. This works in edit mode. *Guide only.*
