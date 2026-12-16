# Stage advance, loops and jumps

## Stage modes

Every stage has one of five modes that decide how the module leaves it. The mode LEDs show the mode of the selected stage. *Guide only for the panel behaviour. The firmware stores a three-bit stage-type field per stage, which has room for these five.*

| Mode | LED | What happens |
|---|---|---|
| Pulse | none lit | The default. A pulse on the Start / Adv input, or a press of the advance switch, moves to the next stage. |
| Advance | adv | The stage advances only when its time runs out. |
| Sustain | sust | The stage advances when its time runs out. A gate on the Start / Adv input pauses it while the gate is high. When the gate goes low the stage carries on with its remaining time. |
| Enable | enbl | The opposite of sustain. The stage waits until a gate arrives on the Start / Adv input, then runs its time while the gate stays high. |
| Stop | stop | The sequence stops on this stage. A pulse on Start / Adv, or a press of the advance switch, continues it. Pressing the "stop" button, or a pulse on the "stop" input, also puts the module in stop mode. |

The firmware confirms that a trigger on the input advances the sequence, and that an advance fires the pulse outputs even when the next stage is the same stage (for example a single-stage loop or a jump to itself). See [Pulse outputs](06-pulse-outputs.md).

> [!IMPORTANT]
> **Needs verification:** how the sustain and enable modes treat a gate that is already high when the stage starts, and what the stop input does when a stage is also timing.

## Loops and jumps

The upper centre of the panel has a jump and loop facility. After a stage, the next stage can be decided by programmable logic instead of just the next number. Loop counters belong to each stage and can be nested to any level.

To set up a loop (guide only):

1. In edit mode, turn the centre knob to the **last** stage of the loop.
2. Press **set**.
3. Turn the centre knob to the **first** stage of the loop. The "jump to" LEDs at the bottom of the display are lit while you do this.
4. Press **set** again to activate the loop counter. The loop count LEDs at the bottom of the display light.
5. Dial in the loop count with the centre knob.
6. Press **set** once more to return to normal editing.

> [!IMPORTANT]
> **Needs verification:** this procedure against a real module, including what the set switch does if you press it with no stage selected, and whether a count of zero or the highest count has a special meaning. The guide gives no more.

## Quick copying of a switch setting

Hold a switch while you move the edit knob across several stages to give them all that setting. See [Editing stages](03-editing-stages.md#programming-adjacent-stages-quickly).
