# Routing audio signals

The signal routing section connects any of eight audio inputs to any of five outputs. It is also a matrix mixer: one output can respond to several inputs, and each connection has its own scale.

## Make a connection

1. Use the upper input and output select switches to choose the crosspoint.
2. Turn the amplitude knob to set the level of that connection.
3. Read the LEDs: a level below full scale shows an orange LED, unity gain or more shows both LEDs, and a single red LED is the maximum, 10 dB above unity.

Push the amplitude knob to connect the signal at full level at once, or to disconnect it.

## Mixing

Several inputs connected to one output are summed. Each is scaled by its own amplitude setting.

To emulate a patch cord, select one input for the output and set its amplitude to unity gain.

> [!NOTE]
> Pushing the knob connects at "full level", which the guide describes as the maximum. When you only want a straight connection, set unity gain with the knob rather than the push, since the maximum is 10 dB above unity.

> [!IMPORTANT]
> **Needs verification:** the guide says a push connects "at full level". Whether that is unity gain or the 10 dB-above-unity maximum is not stated; check by ear or with a meter on a module.

## Encoders at their limits

The audio amplitude encoder has the same limit behaviour as the control voltage one. In Buchla's 30.5A and in 30.5AC1, chatter or overshoot at the lowest or highest value could leave the value away from the limit: a few steps up from 0 (to 3), or down from the maximum. *New in 30.5AC3:* once a value is at its limit, further turning toward it is ignored. See [Routing control voltages](03-routing-control-voltage.md#encoders-at-their-limits) for the details and the test.
