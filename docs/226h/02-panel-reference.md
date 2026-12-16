# Panel reference

The guide has no panel description for the 226h and the firmware does not name the printed legends, so this chapter lists only what the firmware shows. Panel legends are not known from any source available here.

> [!IMPORTANT]
> **Diagram needed:** a front-panel drawing of the 226h with every jack, button, the encoder and the LEDs labelled. It should be made from a real module.

## Controls and jacks

| Control | What the firmware shows | Status |
|---|---|---|
| Six CV inputs | Read by an external 12-bit converter; each becomes a note number (see [CV inputs](03-cv-notes-and-calibration.md)) | firmware |
| Six gate inputs | Rising edges are time-stamped for the six channels | firmware, role inferred |
| Rotary encoder | Gives one step up or down per detent. Selects a channel and adjusts a gain in calibration mode. Its other uses are not known. | partly known |
| Two buttons | Short and long presses are told apart (a long press is 200 ms or more). Used in calibration mode. Which is which on the panel is not known. | partly known |
| Ten LEDs | Six channel LEDs, three mode LEDs and one indicator LED | from 30.1C3 notes |

## Buttons

Both buttons share one debounce. After one press is accepted, a press of either button within about 150 ms is ignored, and a second button pressed while the first is still being checked can cancel it. Press them one at a time and allow a little time between presses. This is unchanged from Buchla's 30.1.

## Encoder

The community encoder fix is described in [Known issues](06-known-issues.md#encoder). With it, normal turning (up to about 100 steps per second) behaves as in Buchla's 30.1, and fast turning is no longer dropped. *New in 30.1C1.*

> [!IMPORTANT]
> **Needs verification:** what the encoder, the two buttons and the mode LEDs do in normal use (outside calibration), and which printed legend each corresponds to. The channel and mode selection mentioned in the 30.1C3 notes could not be matched to specific controls.

## LEDs

The release notes describe the LEDs only for the 30.1C3 power-up twinkle: at most one of the six channel LEDs and at most one of the three mode LEDs can be lit together, plus the indicator LED. That is what the stock firmware can show. Which LED is which was worked out from the firmware, without a schematic.
