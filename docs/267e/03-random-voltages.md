# Random voltages

The 267e has two identical random sections, **A** and **B**. They run independently.

## Fluctuating voltages

Each section keeps a current random target. After a period set by the rate, it chooses a new target from the noise source and glides from the old value to the new one. The glide is smooth and rounded: it starts and ends gently rather than moving in a straight line. The result is a voltage that wanders continuously.

- The **rate** is the sum of the section's rate knob and its rate control voltage input, which then selects the period from a table of 1024 steps. Turning the knob or raising the control voltage changes how quickly new targets are chosen.
- Buchla's guide gives the range as 0.05 Hz to 50 Hz, from barely perceptible movement to rapid fluctuation.

> [!IMPORTANT]
> **Needs verification:** the rate range. The firmware has the table that sets the rates but its values were not decoded, so the guide's 0.05 Hz to 50 Hz is unconfirmed. The module's internal clock also runs about 9 % fast (see [Known issues](07-known-issues.md#timing-runs-about-9-percent-fast)), so measured rates may differ from the guide's figures by about that much.

## Mixing in an external voltage

Each section has an input for an external control voltage and a mix knob. The output is the external voltage at one end of the knob and the random voltage at the other, with a crossfade between. So an external voltage can be passed through unchanged, randomised completely, or randomised to some extent, as the guide describes.

### A useful trick

To randomise a melody or a slow control voltage, patch it into the section's external input and turn the mix knob partway toward random. At the fully external end the voltage passes through; the further toward random, the more uncertain it becomes. (This is a use of the mix described above, not a feature the guide or firmware names.)

## Sampling with a pulse

Each section has a pulse input. A rising edge at the input captures the section's current random value and holds it at the section's held output until the next pulse. The firmware updates the held voltage on the next 1.8 ms refresh after the edge.

- The time correlation of the stored voltages depends on how fast the underlying voltage is wandering when pulses arrive. A slow rate with frequent pulses gives values close to one another; a fast rate gives uncorrelated values. The guide describes this as "arbitrarily wide, voltage controlled time correlations".
- Pulses can come from a clock, a sequencer, or anything that makes a clean rising edge.

## The mix knob and presets

In Buchla's 30.1 the mix knob was stored in presets but recalling a preset did not restore it: the mix always followed the physical knob. The community builds fix this. See [Presets, backup and the bus](05-presets-and-bus.md#the-mix-knobs-are-recalled-with-presets).
