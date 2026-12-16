# CV control

The 251e can pick its stage from an external control voltage. This is used in the **SH** (sample and hold) and **dir** (direct) clock modes; see [Tempo and sync](04-tempo-and-sync.md#clock-modes).

Each sequencer has two inputs for this. The CV goes into its **stop** input, and a pulse on its **start** input either samples it (SH) or holds it (dir). Buchla's 200e User's Guide and the firmware agree on this.

## From voltage to stage

The CV is read with 8-bit resolution, which gives 256 steps, and each stage covers about five steps. The low steps map to stage 0 and the top steps to stage 49:

| Stage | Input steps |
|---|---|
| 0 | 0 to 6 |
| 1 | 7 to 11 |
| 2 | 12 to 16 |
| any stage from 1 to 48 | five steps each |
| 49 | 247 to 255 |

If the 256 steps span 10.24 V, each stage is 0.2 V wide, stage 1 starts at about 0.28 V and stage 49 from about 9.88 V up. This is firmware arithmetic and assumes that scale.

> [!IMPORTANT]
> **Needs verification:** the voltage at which each stage begins on a real module. Feed a steady CV from a meter and note the voltage at which the stage field changes, from 0 to 49. Some users report dir mode reaching only stages 0 to 45 and SH mode 1 to 46 instead of 0 to 49. The firmware's mapping is the same in both modes and covers all 50 stages, so the reports point to the input stage or the CV source, not the firmware. A bench sweep would settle it.

## dir mode

In dir mode the stage follows the CV: when the CV moves into a new stage, the sequencer enters that stage at once. The CV output steps, and the pulse fires again.

A pulse on the **start** input inhibits the stage selection. While the start input is high the CV is read but the stage does not change. When it goes low, the stage addressed in the meantime is not entered until the CV moves again.

> [!IMPORTANT]
> **Needs verification:** the start-input threshold in volts, and the behaviour on release.

Stage 0 is not entered if the CV is parked at stage 0 from power-up. The stage is entered only when the CV changes.

> [!IMPORTANT]
> **Needs verification:** that a CV held at stage 0 from power-up does not enter stage 0. The notes raise this as a possibility.

## SH mode

In SH mode, a rising edge on the **start** input **selects** the stage set by the CV at that moment, enters it and stops. The CV at the moment of the pulse is used, so a CV that changes on the same pulse (for example, from a sequencer that the same pulse clocks) gives the new value, not the value before the edge.

Some users see SH mode land one stage higher than dir mode would for the same voltage. The firmware notes suggest the gate signal can disturb the CV measurement (crosstalk) and that Buchla's code reads the CV in the same cycle in which the pulse is high. No fix has been made.

> [!IMPORTANT]
> **Needs verification:** apply the same steady CV in dir and SH modes. If SH lands one stage higher, the crosstalk explanation is right. Repeat with a higher source impedance: the offset should grow.

## Stage flicker (fixed)

When the CV sat exactly at the edge between two stages, a little noise made the stage flicker. In dir mode every flip re-entered the stage (CV out stepped, pulse re-armed). In 30.7C3 and later a new stage is accepted only when the CV is at least one step inside it, which leaves a two-step band at each boundary. A clean ramp from 0 to full and back changes the stage exactly 49 times up and 49 times down. A CV parked on the first step of a stage keeps the previous stage. *New in 30.7C3.*

> [!IMPORTANT]
> **Needs verification:** the stage-flicker fix has not been tried on a module.

## The master clock CV

The master clock CV input and its depth pot modulate the tempo of all sequencers; see [Tempo and sync](04-tempo-and-sync.md#master-clock).
