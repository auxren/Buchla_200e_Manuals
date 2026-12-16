# Panel reference

This chapter lists the controls, lights and jacks of the 257e. Names in quotation marks are legends printed on the panel, as used in Buchla's 200e User's Guide.

> [!IMPORTANT]
> **Diagram needed:** a labelled panel diagram. The guide shows only 256e panels, and does not show the 257e's lower sections.

## How the panel is organised

The panel has two kinds of section.

- **A and B** at the top. The guide says they work like the sections of the 256e, so the controls in the table below are those of a 256e section. The 257e's own layout may be arranged differently; the guide shows no 257e panel.
- **C to H** below them. The guide describes them together: each has an input, a slewed CV output, a pulse output and two lights. The slew time knobs are shared in pairs.

The guide describes the sections A and B as independent, and the sections C to H as having independent inputs and outputs.

## Sections A and B

| Control | What it does |
|---|---|
| "A1 in", "A2 in" jacks | The two input voltages to choose between or blend. |
| "In Select" jack | A voltage here takes over from the select knob and sets the blend between A1 and A2. |
| Select knob (beside the jacks, marked A1 and A2) | Blends A1 and A2. At 0 only A1 passes; at full only A2. Turn it to 0 before using the In Select jack. |
| "Output @ 0 Volts In" knob | The output voltage when the input to the transfer function is 0 V. |
| "Output @ 10 Volts In" knob | The output voltage when the input is 10 V. |
| "Transfer Function" display | A small grid of lights. It draws a rough picture of the transfer function. |
| "Breakpoint" button (green) | Turns the breakpoint on and off. |
| "in value" knob | The input voltage at which the breakpoint sits. Active only with the breakpoint on. |
| "out value" knob | The output voltage at the breakpoint. Active only with the breakpoint on. |
| "Control Voltage Out" jack (blue banana) and its light | The processed output. The light shows the output. |

See [Sections A and B](03-transfer-function.md) for how these work together.

## Sections C to H

| Control | What it does |
|---|---|
| CV input | The voltage to be slewed. |
| Negative slew knob | The time the output takes to follow a falling input. |
| Positive slew knob | The time the output takes to follow a rising input. |
| Grey banana inputs (one per slew knob) | CV added to the knob's position. |
| Rate / Time / Auto-Pulse switch | Short press chooses Rate or Time slewing. Holding it for 2 seconds turns auto-pulse on or off. |
| Blue banana | The slewed CV output. |
| Red banana | The pulse output. |
| Red light | Lights with every pulse output. The guide also says it lights to show auto-pulse is enabled. |
| Blue light | Shows the CV output. |

The slew time knobs run from about 0.01 to 10 seconds. See [Sections C to H](04-slew-and-auto-pulse.md).

> [!IMPORTANT]
> **Needs verification:** which sections share which knobs. The guide says only that the slew parameters are "shared in pairs". Check on the panel which pairs of sections are tied together, and whether each pair has its own Rate / Time switch.

## Remote Enable

| Control | What it does |
|---|---|
| "rem enable" button and light | Connects the module to the preset manager's central library. A lit light means it is connected. |

A tap toggles Remote Enable. Holding the button for about a second makes the module announce its version on the bus. See [Presets, Remote Enable and the bus](05-presets-and-bus.md#remote-enable).

## What the firmware counts

The firmware's notes count 14 knob values stored in each preset, six button inputs and a processor that reads three external converter chips (24 inputs) and drives 16 outputs. These counts are not matched against the panel here, because the firmware notes do not say which knob or jack is which.
