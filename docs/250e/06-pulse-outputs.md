# Pulse outputs

## Three pulses

The 250e has two programmable pulse outputs and an "all" output. All stages produce a pulse at the **"all"** output. Pulses **1** and **2** are chosen per stage: in edit mode, select the stage and toggle the pulse 1 and pulse 2 switches. A lit LED means the stage fires that pulse. *Guide only for the panel procedure.*

The firmware confirms three pulse outputs. Pulse 1 and pulse 2 are each switched by a flag in the stage's record, and the third is not switched at all, so every stage fires it. That third pulse is presumably the "all" output. *Mapping inferred.*

## When a pulse fires

A pulse fires each time a stage starts. This includes a stage that follows itself, such as a one-stage loop or a jump to the same stage. *Confirmed by the firmware.*

## Pulse width

Each pulse is a fixed short pulse of about 3 ms. It is not set by the stage time or by the length of the trigger that caused it. *Firmware only.*

> [!IMPORTANT]
> **Needs verification:** the pulse width on a scope, and that jack for jack the outputs are as described above.

## Pulses and strobe mode

In strobe mode of the CV stage select, the pulses fire after every strobe, delayed by about 24 ms, whether or not the stage changed. See [CV stage select](07-cv-stage-select.md#strobed-mode).
