# CV stage select

## What it does

In the lower right section the 250e can choose its stage from an incoming control voltage, instead of stepping through the stages in order. The firmware has three states for this section, cycled by a panel button: off (normal stepping), **strobed** and **continuous**. The firmware's own names for the three states are inferred from how they behave, not from panel legends.

The stage chosen is the voltage's position along the input range, plus an **offset**. The offset control sets which stage you get for an input of zero.

> [!NOTE]
> Buchla's 200e User's Guide says sensitivity is 0.625 V per stage, so that a 10 V swing covers all 16 stages. The firmware divides the 12-bit reading of the input into steps of 250 counts out of 4096, giving 16 stages over the range. That is the same thing only if the input conditioning maps 10 V to the full ADC range. The firmware work could not measure it (which input is which is still unverified).

> [!IMPORTANT]
> **Needs verification:** the volts per stage and the top of the usable range, measured with a stepped voltage on the stage-select input.

## Continuous mode

In continuous mode the stage follows the voltage. The module looks at the input about once every 21 ms and picks the stage from it. When the chosen stage changes, the module jumps to that stage, fires the stage's pulses and restarts that stage's ramp. *Confirmed by the firmware.*

Practical consequences:

- **A change is acted on up to about 23 ms after it happens.** That is one 21 ms look at the input plus a 2 ms decision step.
- **A voltage resting exactly on the boundary between two stages can flicker.** The firmware has no hysteresis or filtering on the stage decision. A flicker restarts the ramp and fires the pulses each time. In the firmware's test, a few counts of noise on a boundary produced a stage change on most 21 ms looks.
- **A fast stepped CV can briefly select an intermediate stage** if the voltage is still sliding when the module looks.
- **At the very top of the input range the stage wraps.** The last 96 counts of the 4096-count range (about 2% at the top) select stage 1 instead of stage 16.

If your quantizer-like patch jitters, move the voltage away from a stage boundary, for example by using the offset control or a small offset in the source.

> [!WARNING]
> Buchla's 30.6b1 and the community builds 30.6C1 and 30.6C2 all behave this way. See [Known issues](10-known-issues.md#stage-select-jitter).

## Strobed mode

In strobed mode the control voltage is sampled only when a pulse arrives on the strobe input, so the stage changes only then. The firmware's behaviour on that pulse:

1. A rising edge on the strobe input starts a delay of about 24.5 ms. This gives the incoming CV time to settle.
2. After the delay the module reads the stage from the CV, jumps to it, and fires the stage's pulses.

Three details the guide does not mention:

- **The pulses fire on every strobe, even if the stage did not change.** The delayed pulse is simply the strobe re-timed to about 3 ms.
- **A strobe pulse during the 24.5 ms delay restarts the delay.** Strobes faster than about 40 Hz (period under about 25 ms) never get through at all.
- **The stage chosen is not compared with the current stage**, so a repeated strobe on the same CV retriggers the same stage.

> [!NOTE]
> Buchla's guide says that with "strobed" active the control is sampled and changes occur only when a pulse is applied. The firmware does that, but it also fires the pulse outputs on every strobe, whether the stage changes or not. This follows from analysis of the firmware and an emulator run, not from a test on a module.

## The offset

The offset control sets the stage for an input of zero. Firmware sees it as an additional term added to the stage number (the input from a second analogue channel is divided by 16 and added, wrapping once past 16). The firmware applies a dead band of about 15 steps on an 8-bit scale, so a small movement of the control may do nothing. *Firmware only; which jack or control feeds which path is unverified.*

> [!IMPORTANT]
> **Needs verification:** which physical input feeds the 12-bit path and which the 8-bit offset path. Check by stepping a slow ramp into the stage-select input and counting the stage LED steps: about one step per 6% of the input range means the 12-bit path.

## After a preset recall

After a preset is recalled, the offset can be scaled in a way that can push the chosen stage past stage 16. The firmware analysis suspects this could address stage records that do not exist. If a stage-select patch misbehaves right after a recall, move the offset control. *Hypothesis from the firmware analysis, not seen on a module.*
