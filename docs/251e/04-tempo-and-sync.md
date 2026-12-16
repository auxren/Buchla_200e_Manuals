# Tempo and sync

## Tempo

Each sequencer has its own tempo in beats per minute (BPM), default 120. The length of a stage is the stage's interval (a note value) at that tempo. At 120 BPM, a 1/16 stage lasts 125 ms and a quarter-note stage lasts 500 ms.

Because each sequencer has its own tempo, you can run, for example, one sequencer at 120 BPM and another at 240 BPM.

### Master clock

The **MASTER CLOCK** section scales the tempo of all four sequencers together. When its bicolor LED is off the multiplier is exactly 1 and every sequencer runs at its displayed tempo. Turning the knob, or applying a CV to the section, speeds up (up to 1.5 times) or slows down (down to half) the clock. The multiplier and depth settings are saved with a preset.

> [!IMPORTANT]
> **Needs verification:** the highest and lowest tempo you can reach. The guide gives 1.5 times and 0.5 times as the limits. The firmware has a multiplier of 0.5 to 1.5 and, separately, a depth control that scales the CV input by a further 0.5 to 1.5. If both act, the combined range could be wider than the guide says. Check with the knob and a CV both at their extremes.

The tempo field accepts 6 to 300 BPM.

### Accuracy (community fixes)

- Two sequencers at different tempos used to drift apart: at 120 and 240 BPM (both 1/16), the faster one slipped about 16 ms per 120-BPM bar. Each sequencer now carries its leftover fraction of a tick from stage to stage, so they stay together. *New in 30.7C3.*
- The tempo ran about 0.7 % fast: 120 BPM at 1/16 gave 124.1 ms instead of 125.0 ms. The tempo now averages 125.00 ms. *New in 30.7C3.*

> [!IMPORTANT]
> **Needs verification:** both the 120/240 BPM lock and the 125.00 ms stage at 120 BPM have been checked only against a model of the firmware. Measure on a module with a scope: pulse edges of two sequencers at 120 and 240 BPM, 1/16, should stay within 0.25 ms over ten minutes.

Editing a stage's tempo or interval shifts the phase of that sequencer by less than one tick (about a quarter of a millisecond).

## Init delay

**init delay** delays the start of a sequencer when it receives a start. A start with a delay entered resets the sequence to its first stage, and the sequence starts when the delay has run out. If the field shows dashes, a start continues the sequence from its current stage without resetting it.

The init delay does not change the timing otherwise. It is ignored when the sequence cycles or loops, because those repeats are not starts. A sequencer started by sync next does honour its init delay. This agrees with the firmware.

Buchla's guide gives the delay as 0.01 to 0.99 seconds, in hundredths of a second.

> [!IMPORTANT]
> **Needs verification:** the delay unit. The firmware stores the delay as a count that works out to about one millisecond per count, which would make the largest two-digit value about 0.1 s rather than 0.99 s. Whether the panel's two digits are scaled by ten before they are stored is not established. Measure a start-to-first-pulse delay on a scope.

## Clock modes

Each sequence has a **clock mode** that decides what moves it from stage to stage. Push the **tempo** knob to step through the modes. Changing the mode stops the sequencer. When the mode is internal, the tempo field shows the tempo; in the other modes it shows the mode name.

The guide calls the inputs "start" and "stop". In the modes below, "start" is the sequencer's gate input and "stop" is its CV input.

| Mode | What it does |
|---|---|
| internal | The tempo advances the sequence. A "start" starts it and a "stop" stops it (the stop is taken on the CV input's rising edge). |
| bA | A "start" advances one stage; a "stop" steps back one stage. |
| JA | A "start" advances one stage; a "stop" jumps to the next stage that has a loop begin, or otherwise to stage 00. |
| SH | A "start" samples the CV on "stop" and uses it to choose the stage. See [CV control](06-cv-control.md). |
| dir | The CV on "stop" chooses the stage directly, and a "start" inhibits this. See [CV control](06-cv-control.md). |
| clo | "start" and "stop" are ignored. The sequencer follows the MIDI clock from the bus. |

The firmware stops the sequence after each bA and JA step. The tempo does not advance the sequence in any mode except internal.

> [!NOTE]
> Buchla's guide says the JA jump goes to stage 00 when no loop begin exists. The firmware notes document only the scan for the next loop begin, not the fallback. Separately, in the firmware, a JA scan starting from a jump to the last stage skips the first stage (see [Known issues](10-known-issues.md)).

> [!IMPORTANT]
> **Needs verification:** JA mode with no loop begin in the sequence: that the jump goes to the first stage.

### Bus-clock mode

In bus-clock mode (clo) the sequencer steps from the MIDI clock on the 200e bus rather than from its tempo. Its stage lengths are counted in MIDI clock pulses, 24 to a quarter note.

A **3/4 pulse width** in bus-clock mode is almost zero, because of an error in Buchla's 30.7. This is not fixed. In bus-clock mode a "trans" pulse lasts one bus clock.

## Sync-next

Sync next is set on a stage with the **sync next** button. When the sequencer **enters** a stage that has sync-next on, it starts the **next sequencer** (sequencer 1 starts 2, 2 starts 3, 3 starts 4, and 4 starts 1).

- The started sequencer always begins at its **stage 1** (or its first stage that is not zero interval), even if it is already running. Its stage timer, loop counters and pulse restart.
- If the started sequencer has an init delay, it waits for the delay.
- A stage with both END (stop) and sync-next stops without starting the next sequencer.
- The two sequencers line up at the moment of the sync, not on the second sequencer's own grid.
- Sequencers 1 to 3 start the next one about one tick (about 0.25 ms) early; 4 starting 1 is exact. This is not fixed.

At different tempos, the second sequencer used to produce a double pulse at the sync point. The double pulse is gone. *New in 30.7C3.*

### Rings of sync-next

If sync-next is set on stage 1 of all four sequencers (no init delay), each starts the next in a ring that never ended, and the module froze until the power was removed. In 30.7C6 each sequencer in a chain is started once, and the chain stops where it would come back to a sequencer that is already starting. A chain that is not a ring behaves as before. *New in 30.7C6.*

The firmware does not define what a closed ring is meant to do. The stop is a safe fallback, not a designed behaviour.

> [!NOTE]
> The sync-next fix was checked on a module on all four sequencers: the module no longer freezes.

## Sequencers at different tempos

Two sequencers at the same tempo stay locked. At different tempos, a pair such as 120 and 240 BPM no longer drifts; other pairs tried in the model stay within one tick (about 0.25 ms). Sync-next is de-doubled but not aligned to the tick.
