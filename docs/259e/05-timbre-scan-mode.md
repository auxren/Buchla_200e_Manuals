# Timbre scan mode

*New in 31.2C9.* Timbre scan mode is a performance mode in which **MORPH scans through timbres** instead of blending the green and red tables.

> [!NOTE]
> Timbre scan mode is not in Buchla's firmware or guide. It is described here from the community release notes. It was first built as 31.2C7, with a different gesture, and was never published in that form.

## What it does

While the mode is on:

- The MORPH knob, the MORPH CV input and the MORPH CV multiplier no longer set the green and red blend. They choose a **position from 1 to 5** among the timbres of **one side**, the side that TIMBRE is editing. With morph at minimum you are at position 1 and at maximum at position 5. There is no wrap-around.
- Between neighbouring positions the sound **glides linearly**, with about 10 ms of smoothing. An LFO into the MORPH CV sweeps through the timbres, and a sequencer stepping the CV steps through them. If you have put custom tables on positions 4 and 5 (see [Custom transfer tables](08-custom-tables.md)) the scan passes through them too.
- The **other side is not heard** while the mode is on.
- Warp, the principal oscillator's pitch, tuning and calibration are unchanged.

> [!IMPORTANT]
> **Needs verification:** how scan positions 1 to 5 correspond to the firmware's timbre numbers 0 to 4 (see [the note on timbre numbers](04-timbres-and-waveshaping.md#timbres-and-the-green-and-red-sides)). The release notes say "timbres 1 to 5" and "positions 4 and 5" without saying whether position 1 is the computed timbre 0.

## Entering and leaving the mode

**Hold MOD TYPE and TIMBRE together for about 3 seconds.** Press the second button within about 0.4 s of the first. Each hold toggles the mode once: hold again to leave.

While both buttons are held, neither does its usual job: no modulation destination step, no timbre step and no side change. Releasing either button restarts the count.

> [!WARNING]
> Do the gesture after start-up. Holding TIMBRE at power-up selects the Original tables instead, and remembers that choice. See [Original tables](04-timbres-and-waveshaping.md#original-tables).

If the second button comes more than about 0.4 s after the first, the first button's own action happens instead. A MOD TYPE press that was not part of the gesture steps the modulation destination by one when it is released, so tap MOD TYPE until it is back where it was.

*Changed in 31.2C9:* the gesture was SYNC with TIMBRE in 31.2C7 and 31.2C8, which did not work on a real module because the other button's release stepped a modulation setting. In 31.2C9, SYNC with TIMBRE does what it does in stock again.

## While the mode is on

| Control | Behaviour |
|---|---|
| TIMBRE click | Does nothing |
| TIMBRE hold | Switches which side is scanned |
| MOD TYPE click | Still steps the modulation destination |
| MORPH LEDs | Breathe slowly, about one second per cycle, instead of showing the morph position |
| Timbre LED | The LED of the scanned side follows the scan |

Entering and leaving, changing the scanned side, and a recall that changes the mode all go through a short crossfade, so there are no clicks at the edges.

## Presets

The mode is stored with the preset (two bytes in its otherwise unused space). A preset saved with the mode on enters the mode when it is recalled and at power-up, because preset 0 is the power-up preset. SAVE while the mode is on stores the timbres you were editing, not the scanned position.

Stock 31.2 and the community builds 31.2C1 to 31.2C3 ignore those two bytes, so on them such a preset plays with MORPH as an ordinary blend.

## Test status

The gesture entering and leaving the mode was checked on one module on 2026-12-05, and the owner reported that it works and looks right. The mode's fades, LEDs and preset flag, and the fact that SYNC with TIMBRE no longer enters it, were checked only in an emulator. See [Known issues](10-known-issues.md#timbre-scan-mode).
