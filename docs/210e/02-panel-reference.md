# Panel reference

The panel has an upper audio section and a lower control voltage section. The select switches choose a crosspoint (one input and one output), and a knob sets the level of that crosspoint.

## Controls

| Control | Location | What it does |
|---|---|---|
| Input and output select switches | Lower (control voltage) | Choose the input and the output of the control voltage crosspoint you want to edit. |
| Level knob (push) | Lower | Sets how much of the selected input reaches the selected output. Pushing it connects at full level, or disconnects at no level. |
| Input and output select switches | Upper (audio) | Choose the input and the output of the audio crosspoint you want to edit. |
| Amplitude knob (push) | Upper | Sets the signal level of the selected audio crosspoint. Pushing it connects at full level or disconnects. |
| Solo switch | Panel | Isolates a single input and turns the LED display into a bar graph of the coefficients. |
| Remote switch and LED | Panel | Connects or disconnects the module from the preset manager. The LED is lit while the module is connected. |

Both level controls are rotary encoders, not potentiometers: they turn continuously and have no end stops, so the position of the knob does not show the value. The LEDs show the value.

## LED indications

The LEDs near each section show the level of the selected crosspoint.

### Control voltage section

| LED pattern | Meaning |
|---|---|
| Both LEDs lit | A direct, full-scale connection. |
| One LED lit | A lesser connection. |

### Audio section

| LED pattern | Meaning |
|---|---|
| One orange LED | A level below full scale. |
| Both LEDs | Unity gain or more. |
| A single red LED | The maximum amplitude, 10 dB above unity. |

> [!IMPORTANT]
> **Needs verification:** the guide describes these LED patterns in words only, and the firmware evidence for this module does not cover the panel LEDs. In particular, check which LED colour and combination corresponds to unity gain and to the maximum on your module. The release notes confirm only that encoder steps and LED updates still run as before.

## The select switches

The guide says the lower switches choose the control voltage input and output, and the upper switches do the same for audio. It does not say how many switches there are or whether they step one way or both ways. See your panel.

> [!IMPORTANT]
> **Needs verification:** how the select switches step (one switch per input and output, or one switch that cycles) is not described in the sources used for this manual.

## Remote

Pushing the Remote switch connects or disconnects the module from the central preset library. The lit LED shows it is connected. See [Presets, Remote Enable and the bus](06-presets-and-bus.md#remote-enable).
