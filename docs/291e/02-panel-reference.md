# Panel reference

The guide's 291e section describes the controls in words and has no panel drawing, so this chapter lists the controls by what they do. Printed legends may differ slightly from the names used here.

> [!IMPORTANT]
> **Diagram needed:** a labelled panel drawing, so the control names below can be matched to the printed legends.

## Controls

| Control | What it does |
|---|---|
| Red edit select switch | Steps through the stages. The stage you are editing is shown by a red LED. |
| Stage LEDs | One red LED per stage shows the selected stage. The green LED in the ninth position shows that play mode is on. |
| Green switch | Turns play mode on and off. You can edit while playing. |
| Central (node) switch | Chooses which of the three filters (nodes) the knobs edit. |
| Rotary encoders | Adjust amplitude, bandwidth and frequency of the selected node, and the modulation intensity. |
| Modulation switch | Chooses among 7 combinations of modulation types. |
| Data wheel | Turn it to change the value in the field under the cursor. Press it to move the cursor between fields and the time field. A sustained press lets you set the LCD contrast; press again to store the value shown. |
| LCD | Shows the exact levels and the modulation amount. See below. |
| Solo switch | Chooses one of the three nodes to listen to alone. It is useful when monitoring the summed output. |
| Expand input | Takes the output of another 291e, to add its three nodes to this one. |
| Morph (control voltage) input | Selects a stage, or scales the stage times. See [Morphing and playing](04-morphing-and-playing.md). |
| Pulse input | Advances the stages in the pulse modes. See [Morphing and playing](04-morphing-and-playing.md#stage-modes). |
| Remote Enable | Turns on bus preset control. See [Presets, backup and the bus](05-presets-and-bus.md#remote-enable). |

> [!IMPORTANT]
> **Needs verification:** the guide does not name the individual jacks or describe the number and positions of the encoders. The control list above follows the guide's description; check it against the printed panel of your module. The firmware reads 20 key codes (0 to 19) and one rotary input path, but the notes do not map them to controls.

> [!NOTE]
> **Amplitude affects only the summed output.** The guide stresses this. Turning a node's amplitude down does not change what you hear from that node's own output.

## The display

The LCD has two lines. In stage-edit mode the first line shows amplitude, bandwidth and frequency, and the second shows the modulation amount, the stage mode and the stage time. The guide's example is:

```
A:99 B:56 F:3.5k
M:98 Sust T:4.0
```

| Field | Meaning | Range |
|---|---|---|
| A | Amplitude | two digits (the guide's example shows 99) |
| B | Bandwidth | two digits |
| F | Centre frequency | a list of 86 values from about 31 to about 4190, shown in abbreviated form (for example 3.5k) |
| M | Modulation amount | two digits |
| mode word | How the stage ends or advances: Free, Cycl, Enbl, Sust, Puls or Stop | see [Stage modes](04-morphing-and-playing.md#stage-modes) |
| T | Stage time | 42 values from .01 to 10 seconds |

The firmware has display layouts matching this: three letter and number pairs on the first line, and on the second line a modulation pair, a four-character mode word and a time. A second layout replaces the mode and time with the text **Cntrl Vltge** when the stage is set to control-voltage selection (see [Morphing and playing](04-morphing-and-playing.md#control-voltage-select)). A third layout is the contrast screen, "Contrast" followed by a digit.

> [!IMPORTANT]
> **Needs verification:** the unit of F (the firmware's table runs 31 to 4190, which looks like hertz) and the exact display of the amplitude and bandwidth scales.

### Upper and lower case letters

Each field letter (a, b, f, m) is shown in lower case or in capitals. A **capital** letter means the filter will **glide smoothly** to the new value of that field. A **lower case** letter means it will **jump** to the new value. The fields are separate, so one parameter can jump while another glides. See [Editing stages](03-editing-stages.md#smooth-and-jump).
