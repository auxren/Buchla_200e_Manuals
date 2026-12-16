# Generators and modes

This chapter covers one generator working on its own. For two generators working together, see [Quadrature mode](04-quadrature-mode.md).

## Choosing a mode

The generator's **mode button** steps through four modes: cycle, transient, sustained and off. The mode light shows the state (dark in off mode). A tap steps the mode. In 30.6C3 and later the step happens when you let go of the button; in 30.6 and 30.6C1 it happens when you press.

| Mode | What happens |
|---|---|
| Transient | A pulse starts the attack. The output rises to 10 V and then falls on its own, whatever the length of the pulse. |
| Sustained | The output rises to 10 V and stays there as long as the input pulse is held. When the pulse ends the decay starts. |
| Cycle | At the end of the decay the generator starts again, so it runs continuously as an oscillator or LFO. |
| Off | Incoming pulses have no effect. Envelopes can still be started by notes arriving over the bus. |

The guide describes the mode as one of "transient, sustained, cyclic or none". The firmware release notes list the stepping order as cycle, transient, sustained, off.

> [!NOTE]
> Stepping from sustained to the next mode fires one envelope. This is unchanged from Buchla's firmware.

## Attack and decay

On a trigger, the output ramps up to 10 V at a rate set by the attack knob plus the attack control voltage. When the pulse ends (or straight away in transient mode), the output ramps down to zero at a rate set by the decay knob plus the decay control voltage.

The guide gives the range of both times as about 1 ms to 10 s, linear over the first 30 ms and exponential from about 30 ms up to 10 s (an input of 3/8 to 1). *Guide only.*

> [!IMPORTANT]
> **Needs verification:** the stated time range and the point where the response changes from linear to exponential. The firmware reads the knob and CV, adds them and looks the time up in a table; the table's end points were not measured against a clock for this manual.

The release notes record that the four generators do not give exactly the same time for the same CV (a few percent apart, from the module's analog CV inputs), and that a CV on one stage can lengthen the other stage of the same channel slightly, up to about 3 % on the test module.

*Changed in 30.6C1.* Seven entries of the time table were out of line with their neighbours. A slow sweep of the knob or CV caused the time to jump (by about 40 % near the short end, and by 3 to 8 % at five points higher up). The entries are now smooth.

## The end-of-decay pulse

When a decay finishes, the generator sends a pulse from its pulse output. In cycle mode the cycle restarts at that moment. You can patch the pulse to another generator's input to chain envelopes. *Guide only.*

## Notes from the bus

With Remote Enable on and the device select switches set to device A, the 281e listens to the internal bus. Note on and note off messages act like pulse inputs, and so does the sustain controller (number 64), which acts like a held pulse. The four sections respond to bus A to D from top to bottom. This is what makes it possible to start envelopes from a MIDI or USB source through a 225e. In off mode, the bus is how an envelope is started.

Notes and note off messages sent over all four bus channels each produced exactly one envelope in the community tests. See [Presets, backup and the bus](06-presets-and-bus.md#bus-notes).

## The OR outputs

The OR outputs combine two generator outputs, one scaled and one at full value. They can give an initial attack transient followed by a sustain at a lower level. The OR levels are not stored in presets. *Guide only.*

## Mode button held at power-up

A mode button that is held while the module powers up counts as one press. With no button held, nothing happens at power-up.
