# Routing control voltages

The control voltage section connects any of eight inputs to any of five outputs. It is the functional replacement for a patch cord, with a level control added.

## Make a connection

1. Use the lower input and output select switches to choose the crosspoint: the input you want and the output it should reach.
2. Turn the level knob to set how much of the input reaches the output.
3. Read the LEDs: both lit is a direct, full-scale connection, and a single LED is a lesser one.

Push the level knob to jump straight to full level, or to disconnect (no level). Push again to toggle.

> [!NOTE]
> The knob is a rotary encoder that changes the level in steps. Each click changes the value by a fixed step. The value stops at the minimum and maximum and does not wrap. *Changed in 30.5AC3:* see [Encoders at their limits](#encoders-at-their-limits).

## Several inputs to one output

An output can be fed by more than one input. The result is the sum of the scaled inputs, so two inputs at half level add up to a full-level signal, and inputs with opposite signs partly cancel.

To copy a patch cord, connect just one input to the output at full level.

## Encoders at their limits

Turning a level knob all the way down to its lowest value, or all the way up to its highest, used to leave the value stuck one step off the limit after a little contact chatter or an extra click. In Buchla's own 30.5A and in 30.5AC1, a control voltage encoder could move four steps back off 0 or its maximum, and the move stayed. *New in 30.5AC3.* Once the value is at a limit, further turning toward that limit is ignored, the value stays there, and the first click back is one step.

> [!NOTE]
> At the top of the control voltage range the up and down steps are slightly uneven, as in Buchla's firmware: stepping up reaches the maximum in one step from 0xFC, but stepping down from the maximum goes one value lower than the way up. This is unchanged.

> [!IMPORTANT]
> **Needs verification:** the limit behaviour was checked in an emulator only and has not been run on a module. Turn the encoder past a limit with a few extra clicks and a wiggle: the value must stay at the limit and one click back must be one step. Chatter at rest just off a limit can briefly flash one step and come straight back (for example 0 to 4 and back to 0); the final value is correct.
