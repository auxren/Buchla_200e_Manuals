# Oscillators and modulation

This chapter covers everything except the choice of timbre, which has [its own chapter](04-timbres-and-waveshaping.md): pitch, the modulation oscillator, what it can modulate, the FM index and sync.

## The principal oscillator

The principal oscillator is a sine wave that is scanned through a transfer table, so its pitch is the pitch of the sine. Its frequency range is about eight octaves, from 27.5 Hz (A0) up to about 7 kHz. Buchla's guide gives 27 to 7040 Hz.

### Pitch

The pitch knob is exponential: equal knob travel is equal musical interval, with eight octaves across the full turn. The pitch CV input adds to this. The firmware's pitch scale is A-anchored: the bottom of the knob is A0 at 27.5 Hz, and each octave doubles the frequency, so the middle of the knob is A4 at 440 Hz.

A pitch arriving as a note-on over the bus also sets the principal pitch, replacing the knob's value; see [MIDI on the bus](06-presets-and-bus.md#midi-on-the-bus). The bus transpose and pitch bend are added to the principal pitch.

> [!NOTE]
> The bottom two octaves are coarse. The oscillator's phase step is an integer, so below about 110 Hz many neighbouring knob positions give the same pitch, and the pitch lands flat of the ideal by up to 67 cents in the lowest octave, 37 cents in the second, 21 in the third and 14 in the fourth. Above that the error is at most about 12 cents, always flat. The firmware analysis shows this; it has not been listened for on a module.

## The modulation oscillator

The modulation oscillator has its own output and acts on the principal oscillator. It has three controls that shape it: a **frequency range**, a **waveform** and a **destination**.

### Frequency range

The range button steps through three states:

| State | Behaviour |
|---|---|
| **Slow** (sub-audio) | About 0.25 Hz to 64 Hz, for use as an LFO. The knob law is quadratic, so the bottom of the range is very coarse (0.25, 0.5, 0.75 Hz and so on) and most of the travel is in the upper part |
| **Audio** | The same exponential law as the principal oscillator, from about 27 Hz to about 7 kHz |
| **Tracking** | The modulation oscillator follows the principal oscillator. The frequency knob now sets an **interval** from the principal, plus or minus four octaves, with the centre of the knob being unison. A bicolor LED shows when it is in tune |

Buchla's guide describes two ranges, one in the audio region of 27 to 7040 Hz and one mostly sub-audio from 0.25 to 64 Hz, and pitch tracking that forces synchronicity with the principal oscillator. The firmware agrees with all of this apart from small rounding in the range ends.

> [!IMPORTANT]
> **Needs verification:** the order the range button steps through the three states, and which LEDs show them. The firmware cycles through slow, audio and tracking, in that order, wrapping after tracking, but the printed legends are not known.

### Waveform

The SHAPE button steps through three shapes: **triangle**, **square** and **sawtooth**, in that order, wrapping after the sawtooth.

### What it modulates

The MOD TYPE button picks what the modulation oscillator, scaled by the FM index, is allowed to move. There are three destinations, each switched on or off:

- the **pitch** of the principal oscillator,
- **warp**,
- **morph**.

Each click steps through the eight combinations in binary order: none, pitch, warp, pitch and warp, morph, pitch and morph, warp and morph, all three. Buchla's guide says three modulation targets can be chosen, singly or in any combination, which matches.

If **none** is selected, the FM index and its CV have no effect at all, and the FM index knob does nothing. The FM index reaches warp and morph at full strength but reaches pitch at a sixteenth of that, so a given setting makes a gentler pitch modulation than warp or morph modulation.

### FM index

The FM index knob sets how much of the modulation oscillator reaches the destinations; its CV multiplier scales the FM index CV input, and the multiplier is centre-zero (negative inverts).

## Warp, morph and the CV multipliers

Warp and morph are described in [Timbres and waveshaping](04-timbres-and-waveshaping.md). Each has a CV input and a centre-zero CV multiplier. Because these multipliers are centred on zero, a stored value of exactly the centre makes the CV input do nothing. The knob has no centre detent, so it takes a deliberate effort to find that point.

## Sync modes

The SYNC button steps through four states, wrapping after the fourth. They differ in how the **modulation oscillator's phase** relates to the principal oscillator. They do not change the principal oscillator, the waveshaper, warp, morph or the FM routing.

| State | LEDs | Behaviour |
|---|---|---|
| 0 | none lit | Free-running. No relationship to the principal and no reset on notes. The direction the modulation oscillator runs in is left over from the last sync mode used |
| 1 | first LED | **Reverse (mirror) sync.** Each time the principal completes a cycle while the modulation oscillator is in the second half of its own cycle, the modulation oscillator reverses direction and runs backward until the next such event. The phase is never cut, so this is the smoothest sync: a sawtooth modulation oscillator becomes a triangle locked to the principal |
| 2 | second LED | **Restart sync.** At the principal's cycle boundary the modulation oscillator's phase is reset to zero, but only if the modulation oscillator is already within about an eighth of a cycle of its own start or end. It pulls the modulation oscillator into lock near 1:1 and near simple ratios, and leaves it free-running when far from them, without the click of an unconditional hard sync |
| 3 | third LED | **Note restart.** The modulation oscillator free-runs forward, but its phase is reset to zero whenever a new note arrives over the bus. From the panel alone, with no bus notes, it is the same as state 0 with a forward direction |

State 1 does nothing in the **slow** range: the slow path never reverses, so it behaves like state 0.

> [!NOTE]
> Buchla's 200e User's Guide says the sync facility synchronises to MIDI note-on messages or to subdivisions of the principal oscillator, with hard sync truncating the waveform and soft sync using a phase-locked loop. The firmware has no phase-locked loop: of its four states, one resets on note-ons, one reverses direction (the nearest to the guide's "soft" sync), and one is a gated restart (the nearest to "hard"). Neither is described by the firmware as locking to subdivisions of the principal, though lock near simple ratios follows from how they work. This manual describes the firmware.

> [!IMPORTANT]
> **Needs verification:** the printed legends for the four sync states, and by ear whether the state 1 and 2 behaviours lock the modulation oscillator as described. The behaviour is read from the firmware; it was not checked by ear on a module.
