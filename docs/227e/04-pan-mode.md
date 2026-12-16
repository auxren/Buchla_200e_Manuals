# Pan mode

*New in 30.1C2.* Pan mode turns one of the four primary inputs into a positioner that places the signal at a point on a line through the four outputs, driven by a control voltage. It is not in Buchla's 30.1 or in Buchla's guide.

Pan mode is per input: each of the four inputs can be in standard mode, swirl mode or pan mode independently.

> [!WARNING]
> Pan mode is part of a pre-release, tested on one module. It was judged working by ear. The voltages and times below are the design figures from the release notes and have not been measured. See [Known issues](07-known-issues.md#how-much-has-been-tested).

## Entering and leaving

- **Enter:** hold the input's swirl button for about 0.8 seconds. The swirl LED then **blinks about twice a second**.
- **Leave:** hold the button again. The LED goes off and the input returns to **standard mode**. It does not go back to swirl.
- A short press of a swirl button still toggles swirl mode, but now acts when you release the button.

> [!IMPORTANT]
> **Needs verification:** the 0.8 s hold time and the blink rate are calculated from the processor clock, not timed on a module. If your module's processor ran at a different speed, the hold would be about 1.2 s and the blink about 1.3 Hz.

Only one swirl button can enter pan mode at a time. If you press a second button while holding the first, the second acts as a normal press.

## What the controls do in pan mode

| Control | In pan mode |
|---|---|
| Rate CV input | Position along the four outputs in the order **C, A, B, D**. |
| Ampl CV input | A slew limiter on the position: it sets how slowly the position follows a change in the rate input. |
| Rate knob | An attenuator of the rate input. |
| Ampl knob | An attenuator of the ampl input. |

### Position

| Rate input voltage | Position |
|---|---|
| 0 V | About 100 percent in C |
| 3.33 V | About 100 percent in A |
| 6.67 V | About 100 percent in B |
| 10 V | About 100 percent in D |

Between two neighbouring outputs the signal is mixed linearly between them. At the midpoint each side is about 6 dB down. This is a linear crossfade, not an equal-power one, so you hear a small level dip between positions.

### Slew

A full 0 to 10 V move can take anywhere from instantly to about 17 seconds, set by the ampl input. The position is recalculated about 93 times a second, which suits control voltages and slow modulation but not audio-rate signals.

### The knobs

Both knobs only scale their inputs. With a knob fully counter-clockwise its input adds nothing. The top of the knob range counts as fully clockwise. Unlike standard mode, turning the rate knob fully clockwise does not hand over to the CV input; the CV is always what moves the position.

> [!NOTE]
> The consequence is that you cannot place a signal by hand. With the rate knob fully counter-clockwise, or nothing patched into the rate input, the signal sits at 100 percent C. To move it, patch a control voltage into the rate input and raise the rate knob.

> [!IMPORTANT]
> **Needs verification:** the direction of the knobs in pan mode is a design assumption in the release notes, not checked along the knob travel. The 0 V, 3.33 V, 6.67 V and 10 V points, and the slew times, have not been metered.

## Pan mode and presets

Pan mode is stored in presets and restored on recall, including at power-up if slot 0 holds it. Presets made before 30.1C2 are unaffected. See [Presets, backup and the bus](05-presets-and-bus.md#pan-mode-in-presets) for what happens if you move a pan preset back to older firmware.

## The blink

The blink is shared: putting one input into pan mode restarts the blink for every input already in pan mode, so the LEDs always blink together. While any input is in pan mode the module refreshes its panel about every quarter of a second. A listening check for a tick at that rate found none so far.
