# Sections A and B: the transfer function

Buchla's guide says sections A and B of the 257e work like the sections of the 256e and sends the reader to the 256e pages for them. This chapter is written from those pages, checked against the firmware where it could be. Everything below applies equally to A and B, which are independent.

## Step 1: choose or blend the input

Two jacks, "A1 in" and "A2 in", feed the section. The select knob mixes them: at 0 you get only A1, at full only A2, and in between a proportional blend of both.

To control the blend by voltage, turn the select knob to 0 and patch a voltage into "In Select". That voltage replaces the knob. A voltage of 0 gives A1, and a full-scale voltage (10 V) gives A2.

If nothing is patched to A1, the blend leaves only the A2 share, so the section multiplies the select value and A2. This is how you multiply two voltages: put one on "In Select" and the other on "A2 in", leave A1 empty and turn the select knob to 0.

## Step 2: the transfer function

The blended voltage is then passed through a transfer function. Think of a graph with the input voltage (0 to 10 V) along the bottom and the output voltage up the side.

### Without a breakpoint

The function is a straight line between two points you set:

- "Output @ 0 Volts In" sets where the line starts: the output for an input of 0 V.
- "Output @ 10 Volts In" sets where the line ends: the output for an input of 10 V.

Other inputs are interpolated along the line. The two breakpoint knobs ("in value" and "out value") do nothing in this mode. The "Transfer Function" display shows two lights, one at the left and one at the right, for the two end points.

Some useful settings:

| 0 V out | 10 V out | Result |
|---|---|---|
| 0 | 10 | Transparent: the output copies the input. |
| 10 | 0 | The input is inverted. |
| 2 | 8 | The input is scaled down and lifted. |
| 5 | 5 | A fixed output of 5 V whatever the input. |

Patched with a multiplication on the input (see above), the inverted setting gives the inverted product of the two voltages.

> [!NOTE]
> The firmware confirms the no-breakpoint behaviour: it maps the input linearly between the two end-point knob settings. The firmware notes do not cover the select blend, so that part is from the guide.

### With a breakpoint

Press the green "Breakpoint" button. A third light appears in the display, and the transfer function becomes two straight segments that meet at a point you place:

- "in value" sets the input voltage of the point (left to right).
- "out value" sets the output voltage of the point (bottom to top).

The line runs from the 0 V point to the breakpoint, then on to the 10 V point. Press the button again to remove the breakpoint.

Examples with the breakpoint on:

- 0 V out at 2, 10 V out at 10, breakpoint at in 8 and out 2: the output stays at 2 V until the input reaches 8 V and then rises quickly to 10 V.
- 0 V out at 8, 10 V out at 10, breakpoint at in 2 and out 0: the output starts at 8 V, falls to 0 V as the input reaches 2 V, then rises to 10 V at 10 V in.

The first example matches one given in the guide; the second is worked out from the same rule.

> [!IMPORTANT]
> **Needs verification:** the breakpoint behaviour is from the guide only. The firmware notes do not cover it. Check that the response bends at the point you set, including when the breakpoint is at the extremes of the knobs.

> [!NOTE]
> The display is a rough indicator only. Buchla's guide says the real voltages are computed to a high precision and are suitable for pitch. See [Resolution](#resolution).

## Resolution

The firmware reads each input through a 12-bit converter and then filters the reading with a small hysteresis window (about 15 converter counts), so a very small change in input may not reach the output. The firmware notes also show that the maximum reading is limited to 2047 counts before it is used. A fixed small offset of 8 counts is subtracted from every channel.

> [!IMPORTANT]
> **Needs verification:** what these figures mean in volts. The firmware analysis does not give the converter scale or whether the 15 counts apply before or after the limit, so the smallest input step that reaches the output is not known. If you use the module for pitch, check tracking with a tuner or a meter over the range you use.

## Notes for other 200e users

Buchla's note that the 256e has two processors, and that its firmware is read or loaded with the breakpoint buttons A and C, is for the 256e. The community release notes for the 257e use the Remote Enable button for loading and for reading the version. See [Firmware and updates](06-firmware-and-updates.md).
