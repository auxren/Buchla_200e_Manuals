# The MIDI decoder

The MIDI processor turns MIDI messages into voltages and pulses. It does this through busses. Each bus listens to one MIDI channel, and more than one bus may listen to the same channel, so one channel can supply notes and several controller voltages at once.

Choose a bus with bus select. The LED next to the bus lights, and the LCD shows that bus's page. The firmware knows busses A to H (notes) and J, K, L, M, N and P (controllers, clock). There are no busses I or O.

## Note busses A to H

There are two sets of note busses: A to D, and E to H. Busses A to D are also carried on the internal bus to other modules ([next chapter](04-internal-bus.md)); all eight can be patched from the panel.

Page for A to D, for example: `Bus:A Ch:15 Poly` over `Tr:24 Ft:75 Vl:/`. Busses E to H show the same without a fine-tune field. Use the cursor buttons to select a field and the knob to change it.

| Field | Meaning |
|---|---|
| Ch | MIDI channel 1 to 16 whose notes go to this bus. Channel 0 leaves the bus inactive. |
| Poly or Mono | Mono: a new note cuts off the previous one. Mono is the default and best when you have few oscillators or want one oscillator per MIDI channel. Poly: up to four notes are shared between the four busses of the group (A to D or E to H), but only if those busses are set to the same MIDI channel. |
| Tr (Xpose) | Transposes incoming notes in semitones, from -24 to +24 (two octaves either way). |
| Ft | Fine tuning, busses A to D only. 0 is standard A = 440 Hz. `An` means no fine tuning is added by the decoder, so use the oscillator's own fine-tune knob. Values 1 to 99 raise the pitch in cents. |
| Vl | Velocity curve, shown as a small graph character. `/` is the normal linear response; slanted or bent characters are other curves. Reversed curves are useful for voltage-controlled crossfading. |

> [!NOTE]
> The firmware contains the page layouts quoted above, including the `Ft:An` text and the absence of a fine-tune field on E to H. What each Vl character does, and the exact set of curves, is not documented in the firmware notes. **Guide only.**

### Poly mode and the internal bus

Poly mode distributes up to four notes only among busses A to D or among busses E to H, not across the two groups.

### Sustain

The firmware recognises controller 64 (the sustain pedal) itself. While the pedal is down, released notes are kept; when it is released, the held notes are freed. Other controllers are ordinary assignable controllers. See [All Notes Off](#all-notes-off-and-midi-reset).

## Controller busses J to P

Busses J, K, L, M, N and P handle controllers and clock. Each has two outputs, (a) and (b), set on the page `Bus:J Channel:15` / `Cntrllrs:PW:125`. Each output can follow:

- PW, the pitch wheel (pitch bend);
- AFT, channel aftertouch;
- a continuous controller number from 0 to 125.

The outputs are 0 to 10 V control voltages. Typical controller numbers on keyboards: 1 for the modulation wheel, 7 for volume, 64 for the sustain switch.

> [!TIP]
> Pitch bend on a channel assigned to busses A to D may already reach oscillator modules over the internal bus. If you also assign PW on a J to P bus for the same channel, you are bending twice in different places.

## Clock divisions

If you turn the Channel field of a controller bus past 16 (and before 0), the field reads `Clock` and the page changes to `Bus:J Chan:Clock` / `Div: 1/4 : 3/8`. Each bus has two divisions, each a count over a note length. A 10 V pulse is issued after every count of those note lengths of incoming MIDI clock. In the example, 1/4 gives a pulse every quarter note and 3/8 a pulse every third eighth note.

- The numerator (count) is 1 to 8.
- The denominator is a note length: 1 whole, 2 half, 3 half-note triplet, 4 quarter, 6 quarter-note triplet, 8 eighth, 12 eighth-note triplet, 16 sixteenth, 24 sixteenth-note triplet, 32 thirty-second.

The firmware counts MIDI clock bytes only while the module is in the running state (after Start or Continue, until Stop), so divisions stop when MIDI Stop arrives and restart on Start. Start also resets the counters. **Confirmed by firmware** for run/stop; the count and length ranges are **guide only**.

## All Notes Off and MIDI Reset

> [!NOTE]
> Buchla's 200e User's Guide says the MIDI Reset button restores all voltages and internal parameters and sends "all notes off" and "all controllers off" messages. The firmware analysis notes do not cover the button itself. They do show that the module ignores an *incoming* All Notes Off message (controller 123): it is handled like any ordinary assignable controller. Only Note Off messages (and releasing the sustain pedal) release notes. If a note hangs, send the Note Off, or press MIDI Reset.

> [!IMPORTANT]
> **Needs verification:** what MIDI Reset sends and to which outputs. The guide says it sends all-notes-off and all-controllers-off to all channels, but MIDI Out is not implemented on the 225e, so the effect is probably on the module's own outputs and on the bus.
