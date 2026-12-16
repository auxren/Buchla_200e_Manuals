# Editing stages

## Choosing the stage and the node

1. Use the **edit select switch** to choose a stage. A red LED shows which one.
2. Use the **central switch** to choose which of the three nodes you are editing.
3. Turn the **rotary encoders** to set amplitude, bandwidth and frequency. The LCD shows the exact values.

A stage covers all three nodes, so the three nodes of a stage are edited one after another. You can use from one to eight stages.

You can do all of this while the module is playing (green LED lit). You hear each change as the filter plays. See [Morphing and playing](04-morphing-and-playing.md).

## Moving the cursor and changing a value

The data wheel works on the field under the cursor.

- **Press** the data wheel to move the cursor between the field letters and the time field.
- **Turn** it to change the field's value.
- **Press and hold** it for a moment to adjust the LCD contrast. Press again to store the displayed value.

This follows the guide. The firmware has the matching contrast screen.

> [!IMPORTANT]
> **Needs verification:** the exact length of a "sustained press" and the order in which the cursor visits the fields.

## Smooth and jump

The letter in front of each field decides how that field changes between stages.

| Letter | Behaviour |
|---|---|
| Capital (A, B, F, M) | The filter **glides** to the new value over the stage time. |
| Lower case (a, b, f, m) | The filter **jumps** to the new value. |

The fields are independent. For example, the frequency can jump while the level glides slowly. The time field sets the stage time in either case.

## Modulation

The three parameters (amplitude, bandwidth and frequency) can be modulated by signals patched into the modulation inputs.

- The **modulation switch** selects among **7 combinations** of modulation types.
- The **encoder** sets the **intensity** of the modulation, which the LCD shows as the M field.

> [!IMPORTANT]
> **Needs verification:** which modulation inputs the 7 combinations switch between. The guide does not list them and the firmware notes do not decode them.

## Stage time

The T field sets how long the stage lasts. There are 42 values from .01 to 10 seconds, in steps that get coarser as the time grows (for example .01 to .09, then .10 to .20 in steps of .02, then up to 10 in larger steps). When a control voltage is not selecting stages, the voltage applied to the morph input multiplies all the stage times. See [Morphing and playing](04-morphing-and-playing.md#stage-times).
