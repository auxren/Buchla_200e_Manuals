# Panel reference

This chapter lists the controls and indicators of the 281e. The guide's 281e section is short and does not list every printed legend, so this chapter describes controls by function and uses the names the guide and the release notes use.

> [!IMPORTANT]
> **Diagram needed:** a labelled panel diagram showing the two pairs, the mode buttons, the quadrature buttons and lights, the attack and decay knobs and CV inputs, the pulse in and out jacks, the OR outputs and the Remote Enable button.

## How the panel is organised

The panel is two identical halves. The top half is generators A and B, the bottom half is C and D. Each half is run by its own processor. Each generator has:

- a trigger (pulse) input;
- an **attack** control and a **decay** control, each a knob plus a control voltage input;
- a **mode button**, a momentary switch that steps through the generator's modes, with a light;
- an output at 0 to 10 V;
- a **pulse output** that fires at the end of the decay.

Each pair also has:

- a **quadrature button** with lights near the outputs that show whether the pair is linked;
- **OR outputs** that combine the two outputs of the pair.

The **Remote Enable** button and light sit on the module and connect it to the preset manager and the bus.

## Controls

| Control | What it does |
|---|---|
| Mode button (one per generator) | A tap steps the generator through its modes: cycle, transient, sustained and off. Hold it for about a second to step the curve shape (LIN, LOG, EXP) instead. See [Generators and modes](03-generators-and-modes.md) and [Curve shapes](05-curve-shapes.md). |
| Attack knob and CV | Set the rise time. The knob setting and the control voltage are added. |
| Decay knob and CV | Set the fall time, in the same way. |
| Quadrature button (one per pair) | A tap links or unlinks the pair. Held at power-up it loads firmware into that pair's processor. Held for about two seconds with a preset manager running, it reports that processor's version. |
| Remote Enable button | Connects or disconnects the module from the preset manager and the internal bus. The light is red when connected. |

> [!NOTE]
> Buchla's guide says the mode button is a momentary switch that selects "transient, sustained, cyclic or none". The release notes list the stepping order as cycle, transient, sustained and off. In 30.6C3 and later the step happens when you release the button, not when you press it.

## Lights

| Light | Meaning |
|---|---|
| Mode light (one per generator) | Shows the mode. From 30.6C3 it also shows the curve shape: steady for LIN, a slow blink (1 s on, 1 s off) for LOG, a fast blink (2.5 per second) for EXP. It is dark in off mode. |
| Quadrature lights | Show that a pair is linked. |
| Remote Enable light | Red when the module is connected to the preset manager and the bus. |

When a processor refuses to start after a bad load, its eight lights alternate in two groups of four; see [Firmware and updates](07-firmware-and-updates.md#if-a-load-did-not-complete).

## Jacks

| Jack | Notes |
|---|---|
| Pulse inputs | A pulse starts the attack. In sustained mode the output stays high while the pulse is held. |
| Pulse outputs | A pulse is sent when a decay ends. |
| Function outputs | Each generator ramps between 0 and 10 V. |
| OR outputs | Combine two outputs, one scaled and one at full value. They are not stored in presets. |
| Time CV inputs | Attack and decay control voltages. |

> [!IMPORTANT]
> **Needs verification:** the exact printed legends and the number and placement of the OR outputs and CV inputs on the panel. The guide describes them in words only.

## Bus addressing

On the bus, the sections from top to bottom answer as bus A to D. The guide says the device select switches on the back of the unit must be set to device A for this to work. These switches are not described in the firmware notes. *Guide only.*
