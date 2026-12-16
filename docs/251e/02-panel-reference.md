# Panel reference

This chapter lists the controls, displays, LEDs and jacks of the 251e. Control names in quotation marks are the legends printed on the panel, as used in Buchla's 200e User's Guide.

> [!IMPORTANT]
> **Diagram needed:** a labelled panel diagram showing the four sequencer sections, the SEQ. EDIT section, the STAGE EDIT section, the MASTER CLOCK section and the jacks.

## How the panel is organised

The panel has a row for each of the four sequencers and two shared editing sections.

- Each **sequencer** has a "display/edit" button, a start/stop toggle, a stage display, a CV output and a pulse output, and "start" and "stop" inputs.
- The **SEQ. EDIT** section sets things that belong to a whole sequence: tempo, init delay, reverse, END and cycle, sync next, COPY and CLEAR. It acts on the sequencer whose "display/edit" button is lit.
- The **STAGE EDIT** section sets the parameters of one stage of that sequence: interval, voltage, cents, duration, loop and the stage number.
- The **MASTER CLOCK** section speeds up or slows down all four sequencers together.

The firmware counts 10 two-digit displays, 24 LEDs, 21 buttons, six click-stepped knobs and three analogue pots.

## Selecting a sequence to edit

Press a sequencer's blue **display/edit** button. Its LED lights, and the STAGE EDIT section shows the stage that sequencer is currently on. Turn **stage #** to choose the stage you want to edit. The sequence keeps playing while you edit.

Pressing the lit display/edit button again ends editing. The blue LED then blinks and the edit sections show the live parameters as the sequence plays. Editing is not possible in this tracking mode.

## Knobs

All six knobs step one value per click. In 30.7C6 each knob is read on its own, so you can turn two at once. A brisk turn counts every click up to about 250 clicks per second on clean contacts, and 100 to 150 per second on worn ones. *Improved in 30.7C2.*

| Knob | Turn | Push |
|---|---|---|
| tempo | Sets the sequence's tempo, 6 to 300 BPM | Steps through the clock modes: internal, then bA, JA, SH, dir and clo. See [Tempo and sync](04-tempo-and-sync.md#clock-modes). |
| init delay | Sets the start delay; dashes mean none | Not described |
| interval | Sets the stage's note value, 1/64 to 1/1 | Toggles zero interval (skip the stage) |
| voltage | Sets the stage's voltage, 0.0 to 10.0 V in 0.1 V steps | Switches the display to the cents offset (the display blinks); push again for volts |
| loop | Sets the loop count, 1 to 9 or A | Not described |
| stage # | Selects the stage shown and edited | Used when copying stages; see [Stages and sequences](03-stages-and-sequences.md#copying-stages) |

> [!NOTE]
> The knob push switches are described by Buchla's guide, and the firmware confirms the zero-interval push and the mode selection. The other pushes are known from the guide only.

## Buttons

| Button | What it does |
|---|---|
| display/edit (blue, one per sequencer) | Selects the sequence to edit, and toggles between edit mode and live tracking. In COPY and CLEAR it chooses the destination or target. |
| start/stop toggle (one per sequencer) | Starts or stops the sequencer from the panel. Its LED shows red or green for the sequencer's state. |
| reverse | Plays the sequence backwards |
| END (yellow) | Cycles the selected stage's end marker: nothing, "end", "cycle" |
| sync next | Marks the selected stage as one that starts the next sequencer |
| interval modifier (1.5 and triplt LEDs) | Cycles the selected stage's interval through normal, dotted (x 1.5) and triplet (x 2/3) |
| duration | Cycles the selected stage's pulse: none, trans, 1/4, 1/2, 3/4, x1 |
| beg (loop begin) | Marks the selected stage as the start of a loop |
| copy | Begins and completes a sequence copy or a stage copy |
| clear | Begins and completes a clear of a sequence |
| remote enable | Enables or disables bus control. See [Presets, backup and the bus](07-presets-and-bus.md#remote-enable). |

> [!NOTE]
> Button contacts share one debounce circuit in the firmware. If you hold one button and press a second, the first button's release can be missed, so a held modifier can seem to stick. See [Known issues](10-known-issues.md).

## Displays

The firmware drives ten two-digit displays:

| Display | Shows |
|---|---|
| Four stage displays (one per sequencer) | The stage each sequencer is on |
| tempo and init delay (SEQ. EDIT) | Tempo in BPM, or the clock mode name; init delay, or dashes for none |
| interval, voltage and loop (STAGE EDIT) | The edited stage's note value (shows "0" for zero interval), voltage or cents, and loop count |
| stage number (STAGE EDIT) | The stage being edited |

The voltage display's right decimal point lights when the stage's cents offset is not zero.

Stages are numbered from 0 on the panel (0 to 49). The experimental firmware 30.7C6.1 can show 1 to 50. See [Firmware and updates](09-firmware-and-updates.md#experimental-stage-numbering-307c61).

After a preset is recalled or restored from outside while you are editing, the panel redraws the stage you were editing. *Fixed in 30.7C1.*

> [!IMPORTANT]
> **Needs verification:** which of the ten displays is which. The mapping above follows the guide's sections and the firmware's display-field numbering. Confirm that the four stage displays, the tempo and init delay displays, and the four edit-section displays match the panel.

## LEDs

| LED | Meaning |
|---|---|
| display/edit (blue, per sequencer) | Lit: editing this sequence. Blinking: live tracking. |
| start/stop (bicolor, per sequencer) | Green or red for the sequencer's run state |
| 1.5 and triplt | The interval is dotted or triplet. Both off: a plain note value. |
| Duration LEDs (three) | The pulse choice; two adjacent lit LEDs mean 1/4 or 3/4; none lit means no pulse |
| beg | The selected stage starts a loop |
| End and cycle | The selected stage's end marker |
| copy and clear | The operation in progress |
| MASTER CLOCK (bicolor) | Off when the multiplier is exactly 1; red or green when the clock is sped up or slowed down |
| remote enable | Bus control state. See [Presets, backup and the bus](07-presets-and-bus.md#remote-enable). |

> [!NOTE]
> Buchla's guide says "end" and "cycle" are displayed only for the last stage of a sequence. In the firmware they are flags of the individual stage, and any stage can carry one.

## Jacks

| Jack | Function |
|---|---|
| CV out (four) | Each sequencer's stage voltage |
| Pulse out (four) | Each sequencer's pulse |
| start (four) | Starts the sequencer. In SH mode it samples the CV on "stop". Other modes in [Tempo and sync](04-tempo-and-sync.md#clock-modes). |
| stop (four) | Stops the sequencer. In SH and dir modes it is read as a CV that selects the stage. |
| MASTER CLOCK CV | Speeds up or slows down all four sequencers together |

## Master clock section

A knob and a CV input scale the tempo of all sequencers: the sequencers run exactly at their displayed tempo when the bicolor LED is off, up to 1.5 times faster at the maximum advance and half speed at the maximum retardation. See [Tempo and sync](04-tempo-and-sync.md#master-clock).

> [!IMPORTANT]
> **Needs verification:** the pots. The firmware reads three analogue inputs for the master clock: a multiplier and a depth, plus a CV. The guide describes one knob and one CV input. Identify each pot on the panel, and check the highest and lowest tempo you can reach with the knob and CV together.
