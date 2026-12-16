# Panel reference

Control names in quotation marks are the legends named in Buchla's 200e User's Guide. The guide has no panel drawing for the 272e and describes controls by name only, so this chapter lists what the guide and firmware together establish and does not invent anything else.

> [!IMPORTANT]
> **Diagram needed:** a labelled panel drawing showing the four tuner sections with their displays and LEDs, the slot / frequency / S&H / advance selectors, the auto assign and delete buttons, the sustain switch, the attack and decay pots, the remote switch, and the antenna connectors on the back.

## Sections of the panel

- Four **tuners**, A to D. Each has a display, a knob, and its own status LED. Each tuner is set to one slot, or to a frequency.
- The **selection** controls: "slot" and "frequency" choose what a tuner's display and knob show; "S&H" and "advance" choose how a pulse input is used.
- The **assignment** controls: "auto assign" and "delete". Assignment works on tuner A only.
- The **polyphony** controls: attack and decay, and the "sustain" switch.
- The **remote** switch with its red LED.

## Controls

| Control | What it does | Source |
|---|---|---|
| Tuner knob | Changes the slot number or, when the display shows frequency, the frequency | Guide; firmware (the knob is a click encoder) |
| "slot" LED / mode | The tuner's slot number is displayed and selected | Guide |
| "frequency" display mode | The whole FM band is spread over the 10 V control voltage range; the knob alters the frequency of slot 0 only | Guide only |
| "S&H" LED | The control voltage is sampled by an incoming pulse | Guide |
| "advance" LED | An incoming pulse steps the tuner to the next slot | Guide |
| "S&H" and "advance" both off | The control voltage is read continuously | Guide |
| "auto assign" | Starts a scan that fills the slots with the strongest stations. The display reads "scan" until it finishes | Guide only |
| Press and hold "auto assign" | Opens "SP Edit" for the seek parameters | Guide only |
| "delete" | Removes the station shown on tuner A; stations above it move down one slot | Guide only |
| "sustain" switch | Holds the note while the incoming pulse is above 5 V | Guide only |
| Attack and decay pots | Set the attack and decay times of the notes | Guide only |
| "remote" switch | Connects the module to, or disconnects it from, the preset manager; a lit red LED means connected | Guide; firmware |
| Hold "remote" | Shows the module's software version on the preset manager's display | Guide; release notes |
| Frequency down / up keys | Move the tuned frequency by 100 kHz, limited to 87.5 to 107.9 MHz | Firmware |
| Station list next / previous keys | Step through the station list (21 entries) | Firmware |

> [!IMPORTANT]
> **Needs verification:** the exact panel labels and positions of the frequency keys, the list-stepping keys and the shift function are known from the firmware (panel key codes and the release test plan) but not from the guide. Check them against the panel of a real module.

## Displays and LEDs

Each tuner has a display. During station assignment it reads "scan". The status of each tuner is shown by a red LED. The guide does not say what the LED states mean beyond "status of each tuner"; the firmware analysis shows that LED bits are driven from each channel's mode and flag bytes, without naming the states.

## Antenna connectors

On the back of the instrument: a standard Motorola antenna socket and a blue banana jack. A red LED on the antenna shows it is powered. See [Antenna and station assignment](03-stations-and-slots.md#antenna-setup).
