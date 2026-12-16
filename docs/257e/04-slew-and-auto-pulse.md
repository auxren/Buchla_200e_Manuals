# Sections C to H: slew and auto-pulse

Sections C to H are six slew limiters. The text below is from Buchla's guide (page 55). The firmware notes do not describe the slew arithmetic, so everything here about how slewing behaves comes from the guide alone and has not been confirmed against the firmware.

Each section takes a CV input, slews it, and sends the result to a blue CV output. Each also has a red pulse output. The inputs and outputs are independent, but the slew knobs are shared in pairs.

## Slew knobs

Two knobs set how fast the output can follow the input:

- **Negative slew** sets the speed of a falling input.
- **Positive slew** sets the speed of a rising input.

The range is about 0.01 to 10 seconds. The slew never reaches 0, so even with the knobs fully down there is a little slewing. You cannot get a perfect square or sawtooth wave from the module.

Examples from the guide:

- Put a square wave in and set the two knobs to matching positions: it becomes a sine-like wave.
- Set one knob fully down and turn the other up: you get something nearer a sawtooth.

### CV control of the slew

Each slew knob has a grey banana input. A voltage there adds to the knob's setting, as if the knob were turned further. With the knob fully right, a CV has no effect, because the knob is already at the top of its range. Turn the knob fully left for the widest control by CV.

## Rate or Time

A switch for each section chooses how the slew is measured:

- **Rate** limits how fast the output may move. With a quick input, the output tends to cover a bigger range while it tries to catch up.
- **Time** sets how long the output takes to travel from 0 to 10 V. The guide says this can give a smoother result.

A short press of the switch changes between them. The guide does not say which one the module starts in, or how the choice is shown.

> [!IMPORTANT]
> **Needs verification:** how the module shows which of Rate or Time is selected, and which setting is the default after a preset recall.

## Auto-pulse

Auto-pulse makes the section send a pulse from its red pulse output every time the **output** CV reverses direction.

- **To turn it on:** press and hold the same switch for 2 seconds. The red light comes on to show it is enabled.
- **To turn it off:** hold the switch for another 2 seconds.

With auto-pulse off, the red light lights with every pulse output, as the guide describes for the red and blue lights beside the red banana: the red light shows pulses and the blue light shows the CV output.

### Getting reliable pulses

To get a pulse for each reversal of the **input**, turn the slew knobs down so slewing has little effect. The guide warns that auto-pulse may be less reliable when the slew times are long, above about 35 Hz, or when the input range is small.

> [!IMPORTANT]
> **Needs verification:** the hold time. The guide says 2 seconds. The firmware's button-hold timers are about one second long (1000 ticks of about 1 ms), and the firmware notes do not say whether the section switches use one or two of them. Check how long a hold is needed on a module.

> [!NOTE]
> Auto-pulse is the only place the guide describes the pulse outputs. It does not say what else, if anything, makes the red banana send a pulse, or how long a pulse lasts.

## Saved with the preset

The switch settings and knob positions are what a preset stores. See [Presets](05-presets-and-bus.md). Whether auto-pulse and Rate or Time are part of the stored settings is not stated in the guide; the firmware stores per-section mode bytes, which fits them being saved.

> [!IMPORTANT]
> **Needs verification:** that Rate or Time and auto-pulse come back after a RECALL.
