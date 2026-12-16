# Pulses and loops

## Pulse types

Each stage can fire its sequencer's **pulse output** when the stage starts. Press the **duration** button while editing a stage to cycle through the choices; the three duration LEDs show the choice. When two adjacent LEDs are lit the duration is 1/4 or 3/4, and with all LEDs off there is no pulse.

| Pulse | Length |
|---|---|
| none | No pulse |
| trans | A short fixed pulse (about 3 ms in 30.7C6), the same at every tempo. A trigger with no sustain. |
| 1/4 | A quarter of the stage length |
| 1/2 | Half of the stage length |
| 3/4 | Three quarters of the stage length |
| x1 | The whole stage length. In a run of x1 stages the pulses run together. |

> [!NOTE]
> Buchla's 200e User's Guide describes "trans" as a pulse with no duration. In the firmware it is a short fixed-length pulse: 0.74 ms in Buchla's 30.7 and about 3 ms in 30.7C6.

The pulse starts about 2.2 ms after the stage's CV changes, so the CV has settled before the pulse arrives. For the first part of the pulse (about 0.5 ms) the output is at full level; for the rest it is at about half level.

> [!IMPORTANT]
> **Needs verification:** the pulse levels in volts and the exact pulse timings on a scope. The notes give them as DAC levels, full level then half level, and a start about 2.2 ms after the CV step.

Very short stages (under about 5 ms) make "trans" pulses merge with the next pulse, as x1 pulses do.

### Changes in the community firmware

- **Pressing the duration button while a sequence plays no longer disturbs the timing.** In Buchla's 30.7, the press could make a step early or late, or cut or stretch the sounding pulse. Now the press stores the new width, updates the LEDs and tells the bus, and the new width applies the next time that stage is entered. *New in 30.7C3.*
- **The "trans" pulse is longer.** It was 0.74 ms and could come out short or too weak to strike a 292e low pass gate in strike mode. It now lasts about 2.98 ms (0.5 ms at full level, then half level). *New in 30.7C3.*
- **A pulse edge could be lost or stick** (a pulse stayed high until the next CV step). This is fixed apart from a very small remaining window. *New in 30.7C3.*

> [!IMPORTANT]
> **Needs verification:** scope a trans pulse: it should last about 3.0 ms every time, and a 292e low pass gate in strike mode should respond consistently. These fixes have not been tested on a module.

The trans pulse is still at full level for only its first 0.5 ms; a full-level trans for its whole length was considered but not made.

## Loops

A loop repeats a group of stages. It has two parts: a **beg** (loop begin) marker, shown by its LED, and a **loop count** from 1 to 9 on the last stage of the loop. The count is how many repeats happen before the sequence moves on. Count A repeats always, so only a start pulse gets you out of the loop.

### Setting a loop

1. Select the stage where the loop should begin and press **beg**. The stage's loop count goes to "A" (always) if it was 0.
2. Select the stage where the loop should end and turn the **loop knob** to a count from 1 to 9. The count is how many times the sequence jumps back to the begin.
3. A count of "A" (shown for 10) on a loop end means the loop repeats every time, for ever.

The loop display counts down: it shows the count minus the repeats already done, and when it reaches 0 the sequence moves on and the counter is reset to the original count. The firmware agrees. A stage with a count and no loop begin is a loop end; a stage with loop begin and a count is a loop begin.

> [!NOTE]
> Buchla's 200e User's Guide says a number set on a begin stage means the begin is honoured for that many loops, then the sequence jumps back to the next loop point. That is how Buchla's 30.7 behaves. From 30.7C3 a count on a begin stage is ignored (it only has to be non-zero to mark the begin). *Changed in 30.7C3.*

### Nesting

In 30.7C3 and later, loops **nest**: an inner loop inside an outer loop plays as you would expect. For example, with loop-begin on stages 2 and 4, loop count 1 on stage 5 and on stage 7, and a cycle on stage 8, the stages play in this order:

`1 2 3 4 5 4 5 6 7 2 3 4 5 4 5 6 7 8`

*New in 30.7C3.* Each loop end has its own counter. This order was checked on a module. The other loop fixes below have not been run on one.

In Buchla's 30.7, an end jumped to the nearest loop-begin, so loops did not nest, and a begin's count acted as a limit on how often it could be used.

### Reverse

Loops also run in reverse, with the roles of the loop number and the begin stage reversed, as the guide says. From 30.7C3 a loop-begin jumps back to its matching end, repeating count + 1 times, and then the sequence continues to the stage before the begin. In Buchla's 30.7 it fell to the 50th stage and played the empty stages; that wrap is gone. *New in 30.7C3.*

### START clears loop progress

START zeroes the sequencer's loop counters. In Buchla's 30.7 the counters were cleared only at power-up, so a stale count from an earlier run could skip a loop (copying a sequence into a sequencer, recalling a preset or stopping mid-loop could leave one behind). The same applies when sync-next or a start input starts the sequencer. Resuming a stopped sequencer does not clear them. *New in 30.7C3.*

### Clearing loop-begin

Pressing beg twice on a stage switches the marker off, and it now sets the count back to 0 as well. Before, the stage kept a count of "A" and silently looped back for ever (a "ghost loop"). *New in 30.7C3.*

> [!IMPORTANT]
> **Needs verification:** the ghost-loop fix, and that START clears stale counts. Neither has been run on a module.

### Loops and zero-interval stages

A zero-interval stage is skipped, so a loop marker on it is never evaluated.
