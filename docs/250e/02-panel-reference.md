# Panel reference

This chapter lists the controls of the 250e as Buchla's 200e User's Guide describes them. Names in quotation marks are legends or switch names used in the guide. The firmware analysis does not map physical jacks and switches to firmware functions for this module, so the layout below follows the guide and is **guide only** unless a statement says the firmware confirms it.

> [!IMPORTANT]
> **Diagram needed:** a labelled panel drawing showing the pot rows, the stage display, the centre knob, the edit and set switches, the pulse switches, the lower-left external-input section, the jump and loop section, the lower-right stage-select section and the jacks.

## How the panel is organised

| Area | What it holds |
|---|---|
| Two parallel rows of 16 pots | The large row holds the two voltages of each stage (a switch chooses voltage 1 or voltage 2). The smaller row holds each stage's time. |
| Centre knob and stage display | In edit mode, chooses the stage you are editing. Also used to pick the loop's last stage, first stage and count. |
| Edit switch | Enters edit mode. Pots can always be turned; edit mode is for ranges and the other settings. |
| Range selectors | One of three time ranges (a fourth, blank, selects MIDI clock) and one of six voltage ranges, per stage. |
| Quantize switches | Quantize the selected voltage, or the time. A red quantize LED warns that you are near the edge of a quantize step. |
| Lower left: external inputs | Switches that make a stage take its time and/or voltage from an external input. A "fix" control freezes the external values. |
| Right side: pulses | Pulse switches 1 and 2 and the "all" output. Lit LEDs show which pulses a stage fires. |
| Stage modes | LEDs for adv, sust, enbl and stop. None lit means pulse mode. A button advances the stage, and a "stop" button and input stop it. |
| Upper centre: jump and loop | A "set" switch, "jump to" LEDs and loop count LEDs. |
| Lower right: stage select | Continuous and strobed modes, an offset control, and the stage-select input. |
| Remote Enable | Puts the module in contact with the preset manager. |

The centre knob is probably the module's single rotary encoder, which the firmware reads (see [Editing stages](03-editing-stages.md#the-encoder)).

> [!IMPORTANT]
> **Needs verification:** which physical control is the encoder, and the exact legends of the switches, on the panel of your module.

## Jacks and inputs

The guide names these inputs and outputs:

- **Start / Adv** input: a pulse advances to the next stage in pulse mode. In sustain and enable modes a gate on this input is held to pause or to run the stage. See [Stage advance, loops and jumps](04-stage-advance-and-loops.md).
- **Stop** input: a pulse puts the module in stop mode on the current stage.
- **External voltage inputs**: four of them, selectable per stage for time or voltage. See [Editing stages](03-editing-stages.md#external-control-voltages).
- **Stage-select CV** input and a strobe or pulse input. See [CV stage select](07-cv-stage-select.md).
- Two programmable pulse outputs and an "all" pulse output. See [Pulse outputs](06-pulse-outputs.md).
- The analogue outputs for the stage voltages and time.

The firmware confirms that a pulse or gate on the start/advance input is read by the module and advances the sequence. It does not say what voltage threshold the input uses.

## Remote Enable

The **Remote Enable** button and its LED connect the module to the preset manager. A sustained press shows the firmware version on the manager. See [Presets, backup and the bus](08-presets-and-bus.md#remote-enable).
