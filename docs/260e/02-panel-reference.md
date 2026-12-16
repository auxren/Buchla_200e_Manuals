# Panel reference

Buchla's 200e User's Guide describes the 260e in prose only. It prints no control list, and the firmware notes do not name every panel control. This chapter therefore lists what the guide and the firmware together establish, and does not give legends that no source supports.

> [!IMPORTANT]
> **Diagram needed:** a front-panel drawing of the 260e with every knob, switch, jack and LED labelled with its printed legend. This chapter cannot be completed without it.

## Controls and jacks the sources establish

| Item | What it does | Source |
|---|---|---|
| Mode switch | Selects **barber pole** or **continuous** mode. See [chapter 3](03-modes.md) | Guide |
| Left FM input | Frequency modulation. In barber pole mode only this input is active and it modulates both generators | Guide |
| Five-band spectrum control | Shapes the spectrum of the output | Guide |
| Rate control | Sets the speed of the pitch movement, up to 2.5 octaves per second, and is voltage controllable | Guide |
| Interval control | Sets the pitch interval between the two generators, from quarter-tones to tritones | Guide |
| Pulse outputs | In barber pole mode, pulses to trigger an external envelope generator | Guide |
| Remote Enable button | Connects or disconnects the module from the central preset function. A lit red LED means connected. A long press announces the version. See [chapter 4](04-presets-and-bus.md) | Guide, firmware |
| Two further front-panel buttons | The firmware reads two more buttons besides Remote Enable and acts on each press. Their function is not documented | Firmware |

> [!IMPORTANT]
> **Needs verification:** the panel legends for each control, how many FM inputs there are, which knobs are on the spectrum shaper, how many pulse outputs there are, and what the two further buttons do. Check each against a real panel.

## Panel behaviour that applies to every control

Knobs and switches are read by the module's processor so that their settings can be stored in presets. After a preset is recalled, the position of a knob can differ from the value the module is using. Buchla's guide describes a "knob catcher" on the 200e modules: moving the knob brings its real value to meet the recalled one. Switch positions are always shown by their LEDs.

> [!IMPORTANT]
> **Needs verification:** whether the 260e uses the newer knob catcher, the older one that does nothing until the knob passes the stored value, or neither. The guide says some modules use the older version and does not say which applies to this one.
