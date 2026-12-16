# Panel reference

This chapter lists the controls, indicators and jacks of the 259e by what they do. Buchla's 200e User's Guide describes the module in prose and gives only a few printed legends (principal OSC, mem skew, morph, warp, F.M., c.v. multiplier, memory bank a, b and c, midi sync, remote enable), so many controls here are named by their function. Button names in capitals (REMOTE, SYNC, SHAPE, TIMBRE, MOD TYPE) are the ones used in the community release notes.

> [!IMPORTANT]
> **Diagram needed:** a labelled panel drawing showing the knobs, the six buttons and their LEDs, the memory skew LEDs and the jacks. It should state which printed legend belongs to which control in the tables below.

> [!IMPORTANT]
> **Needs verification:** the printed legend of each knob, button and jack, and which jack feeds which control. The firmware identifies the twelve knobs and six buttons but contains no text, so these tables map firmware parameters to controls by function only. Check them against a panel.

## How the panel is organised

The panel has twelve knobs, six buttons with LEDs, jacks for CV and audio, and a pair of DIP switches on the back. Everything that follows a knob or button position is stored in a preset (see [Presets](06-presets-and-bus.md)).

The controls fall into the two oscillators and a shared part:

- **Principal oscillator**: pitch, pitch CV, the principal FM control, timbre selection (green and red), morph, warp.
- **Modulation oscillator**: frequency or interval, pitch CV, the modulation FM control, waveform, range and tracking, sync, the choice of what it modulates, and the FM index.
- **Shared**: Remote Enable, the DIP switches for the module ID.

## Knobs

All twelve knobs are read by the firmware as positions from 0 to 4095. A knob that is not centred on a stored value works relatively: after a preset is recalled, turning a knob moves the stored value gradually toward the knob's position instead of jumping. Because of the way the panel reads its knobs, a knob swept upwards stops about 0.7 percent short of its true end. See [Known issues](10-known-issues.md#knobs-stop-a-little-short-of-full-scale).

| Control | What it sets | Range and behaviour |
|---|---|---|
| Principal OSC pitch | Base pitch of the principal oscillator | Eight octaves, exponential, about 27.5 Hz (A0) at the bottom to about 7 kHz. See [pitch](03-oscillators-and-modulation.md#pitch) |
| Principal CV multiplier | A multiplier on a CV path into the principal oscillator's frequency. The firmware's analysis found no multiplier on the principal pitch input that the calibration chapter deals with, so which jack this scales is not established | Bipolar: centre is zero, one side inverts the CV |
| Modulation oscillator frequency | Pitch of the modulation oscillator, or its interval from the principal when tracking | See [the modulation oscillator](03-oscillators-and-modulation.md#the-modulation-oscillator) |
| Modulation CV multiplier | A multiplier on the modulation oscillator's pitch CV (the firmware analysis shows the modulation pitch CV passing through it) | Bipolar |
| Modulation F.M. control | Depth of the modulation oscillator's second CV input. With a red memory bank timbre selected, it scans the red memory instead ("mem skew") | One-sided depth, 0 to about half |
| Principal F.M. control | Depth of the principal oscillator's second CV input. With a green memory bank timbre selected, it scans the green memory instead ("mem skew") | One-sided depth, 0 to about a quarter |
| MORPH | Blend between the green and red tables | Linear, red at minimum and green at maximum |
| MORPH CV multiplier | How much the MORPH CV input counts | Bipolar |
| WARP | How far the sine sweeps through the table | Never fully zero and never fully open from the knob alone. See [Warp](04-timbres-and-waveshaping.md#warp) |
| WARP CV multiplier | How much the WARP CV input counts | Bipolar |
| FM index | How strongly the modulation oscillator modulates the chosen destinations | 0 to full, one-sided. No effect if no destination is chosen |
| FM index CV multiplier | How much the FM index CV input counts | Bipolar |

> [!NOTE]
> Buchla's 200e User's Guide calls the knobs that scale the CV inputs "c.v. multiplier" knobs and the knobs that deal with frequency modulation "f.m. modulation" knobs. The firmware shows that the two "F.M." knobs are one-sided depth controls, not true centre-zero attenuverters; the other five multipliers are centre-zero. This manual uses "multiplier" for the centre-zero ones.

## Buttons

| Button | Click | Hold |
|---|---|---|
| **REMOTE** | Toggles Remote Enable, see [Remote Enable](06-presets-and-bus.md#remote-enable) | About 0.4 s: with a preset manager polling, announces the version on the bus; otherwise saves the current settings to preset 0. At power-up, hold it to load firmware |
| **SYNC** | Steps the sync mode through four states, see [sync](03-oscillators-and-modulation.md#sync-modes) | At power-up, hold it for the stock calibration, see [Calibration](07-calibration.md#the-stock-power-up-calibration) |
| **SHAPE** | Steps the modulation oscillator's waveform: triangle, square, sawtooth | At power-up, hold it to select the Twisted tables |
| range button (legend not confirmed) | Steps the modulation oscillator's frequency range: slow, audio, tracking | |
| **TIMBRE** | Advances the timbre of the selected side by one (0 to 7, wrapping) | About 0.4 s: switches between the green and red side. At power-up, hold it to select the Original tables |
| **MOD TYPE** | Steps the modulation destination through eight combinations of pitch, warp and morph | Hold MOD TYPE and TIMBRE together for about 3 s: timbre scan mode, see [Timbre scan mode](05-timbre-scan-mode.md) |

Short presses are all caught. Before 31.2C1 the panel only looked at its buttons every 42 ms, so a very short tap could be lost. *Changed in 31.2C1.*

> [!NOTE]
> Buchla's 200e User's Guide says that pressing and holding the timbre switch for more than 1 second toggles between selecting the green and red tables. The firmware acts on a hold of about 0.4 s (nine 41.6 ms panel scans). A hold of a second or more still works, but the change happens earlier than the guide says.

> [!IMPORTANT]
> **Needs verification:** the printed legends of the button that sets the modulation oscillator's range and of the SHAPE button. The firmware numbers them by input bit, and the release notes name SHAPE as the button held at power-up for Twisted. SYNC, TIMBRE and MOD TYPE are named in the release notes for the 31.2C7 to 31.2C9 scan gesture, and the guide names "midi sync" for the calibration.

## LEDs

| Indicator | What it shows |
|---|---|
| Remote LED | Remote Enable once a preset manager has polled the module. Before the first poll, the firmware also uses it to show that the settings have been edited. The guide says a red LED signifies a connection |
| Sync LEDs | Which of the three LED-marked sync modes is on. The fourth mode (no sync) lights none |
| Mod waveform, range and mod type LEDs | The state of the matching buttons |
| Timbre LEDs (green and red) | The selected timbre of each side, and which side TIMBRE edits |
| Bicolor modulation LED | An "in tune" indication that only runs when the modulation oscillator tracks the principal: the firmware treats the frequency knob as in tune within about a third of a semitone either side of unison. The guide says the LED is extinguished at the zero offset |
| Memory skew LEDs | Lit above the F.M. controls, on some units, while a memory bank timbre makes those controls scan memory |
| MORPH LED bar | The morph position (breathes slowly in scan mode) |

> [!IMPORTANT]
> **Needs verification:** how many LEDs there are for the sync, timbre and mod type groups, their colours, and the exact bicolor LED behaviour. The firmware drives them from shift registers without text, and the guide describes only the bicolor LED and the memory skew LEDs.

## Jacks and switches on the back

- **Audio outputs**: the principal oscillator and the modulation oscillator each have an output.
- **CV inputs**: pitch inputs for the principal and the modulation oscillator, and inputs for morph, warp and FM index. The two F.M. inputs double as the scan inputs for the memory bank timbres.
- **Bus**: the module connects to the internal 200e bus.
- **Two DIP switches on the back** set the module ID A, B, C or D, which is its bus address. See [Module ID](06-presets-and-bus.md#module-id).

> [!IMPORTANT]
> **Needs verification:** the printed legends and positions of the jacks. Which jack is which is not established in the sources.
