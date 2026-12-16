# Panel reference

> [!IMPORTANT]
> **Diagram needed:** a labelled drawing of the 267e front panel. Buchla's guide has no panel drawing for this module, and the firmware does not carry the printed legends, so this chapter lists functions rather than silkscreen positions.

> [!IMPORTANT]
> **Needs verification:** the exact printed legends, jack names and knob order. Check each entry in the tables below against the panel of a real module.

## Random sections A and B

Each section has the same set of controls.

| Control | What it does | Basis |
|---|---|---|
| Rate (bandwidth) knob | Sets how fast the random voltage wanders. It is added to the section's rate control voltage input and the sum selects the rate. | Guide; firmware confirms the sum |
| Rate control voltage input | Voltage control of the rate. Added to the knob. | Guide; firmware |
| External control voltage input | The external voltage that can be passed through the section. | Guide (describes passing external voltages through); firmware |
| External c.v. to random mix knob | Chooses how much of the output is the external voltage and how much is the random voltage. | Guide (pass through or randomise "to any desired extent"); firmware |
| Pulse input | A pulse samples the current random voltage and holds it. | Guide; firmware |
| Fluctuating output and stored (sampled) output | The smooth random voltage, and the held version of it. | Guide; the firmware latches the held voltage on the pulse |

> [!IMPORTANT]
> **Needs verification:** which jacks are outputs and how each is labelled. The firmware shows a held voltage that updates on a pulse and a continuous voltage, but cannot show the jacks.

## Filters

Each of the two filters has the following. The guide describes one set of controls for "the filters"; the module has two.

| Control | What it does | Basis |
|---|---|---|
| Frequency knob and control voltage input | Centre frequency, 31 Hz to 4 kHz | Guide only |
| Bandwidth knob and control voltage input | Passband width, from a few octaves down to about one semitone. The knob works inversely: see [Filters and modulation](04-filters-and-modulation.md). | Guide only |
| Signal input | Normalised to the flat white noise when nothing is patched. | Guide only |
| Mod in | A modulation signal input. | Guide only |
| Modulation knob | With an applied control voltage, sets modulation depth. | Guide only |
| Modulation switch | Selects any combination of amplitude, frequency and bandwidth modulation. | Guide only |

The firmware shows ten panel-controlled voltages in all: four for the random sections' rate and mix, and six more summed with control voltage inputs, which fits three per filter (frequency, bandwidth, modulation depth). This match is an inference, not confirmed.

## Mode buttons

The firmware reads two buttons, each stepping through eight settings (0 to 7) and showing the setting on the panel indicators. Eight settings is exactly the number of ways to choose any combination of three things, which matches the guide's amplitude, frequency and bandwidth modulation switch.

> [!IMPORTANT]
> **Needs verification:** which button belongs to which filter, what each of the eight states means, and how the indicators show them. The firmware map records these only as "mode 0..7" for each button.

## Remote Enable

| Control | What it does |
|---|---|
| Remote Enable button | Connects the module to, or disconnects it from, the preset library. A lit LED denotes a connection (guide). A longer hold announces the module's version on the bus. See [Presets, backup and the bus](05-presets-and-bus.md#remote-enable). |
| Remote Enable LED | Shows the connection. |

## Pulse inputs

The module has two pulse inputs, one per random section. A rising edge samples that section's random voltage. See [Random voltages](03-random-voltages.md#sampling-with-a-pulse).
