# Known issues

Everything here is unchanged from Buchla's firmware unless a build is named. Neither community build has been run on hardware yet.

## MIDI processor (30.9C2)

### Encoder chatter on a detent edge
The encoder has no debounce of its own. Contact chatter on a click boundary can produce pairs of opposite clicks and extra display redraws (flicker). The fix removed lost clicks, not chatter.

### Tap or hold on one button
Tap and hold are told apart by a count of passes of the main loop, about 0.2 s when idle, longer when busy. A press held longer counts as a hold.

### The knob pauses during long operations
During a preset dump or restore over the bus, or a flash save, encoder clicks are not processed and are lost.

### A silent bus device can stall the panel
If a device on the bus does not answer, the module may wait for it without a time limit.

### Panel button thresholds
The buttons are read through a resistor ladder whose converter timing may be tighter than the part's data sheet recommends. The community notes suspect, but have not confirmed, that this causes an occasional missed or extra press.

### MIDI input during stalls
If the module stalls long enough for the MIDI input buffer to fill, the buffer is emptied and the incoming MIDI bytes are lost.

### Power-up encoder position
If the encoder rests at its other detent at power-up, the first click can be counted wrongly.

### MIDI clock pause during store and recall
With Remote on, Save pauses MIDI parsing for tens of milliseconds and Recall, Copy and Exchange for about 0.23 s. See [MIDI timing while Remote is on](06-remote-enable.md#midi-timing-while-remote-is-on).

### All Notes Off is ignored
Controller 123 is not treated as All Notes Off. See [All Notes Off and MIDI Reset](03-midi-decoder.md#all-notes-off-and-midi-reset).

### Copy and Exchange range check
*New in 30.9C2.* Only the slot numbers are checked. A Copy whose destination overlaps its source inside the bank is still accepted. A damaged frame that still looks like a valid in-range Copy or Exchange is still carried out. Turning Remote off when you are not using bus preset functions is the safest setting.

### Not run on hardware
30.9C2 is emulator-verified and independently reviewed, but not yet flashed to a module.

## Storage processor (32.3C1)

- **Encoder ignored during long operations.** During a save, load or transfer encoder clicks are discarded on purpose, and the position tracking can shift by one transition afterwards.
- **Brief blind spot.** Each time the button-5 message is shown, the encoder is not watched for a few milliseconds.
- **Direction page.** On one display page the encoder only shows a direction indicator; any number of clicks count as one.
- **Click mid-detent.** After a stray transition the click point can shift by half a detent. The community fix removes the usual cause, not the effect.
- **Waits without a time limit.** The LCD, UART and bus handling can wait without a limit, so a failed LCD or bus can hang the module.
- **Not run on hardware.** 32.3C1 has only been checked in the lab.

## Needs verification, summary

- The MIDI Reset button's exact effect ([MIDI decoder](03-midi-decoder.md#all-notes-off-and-midi-reset)).
- Whether the clock stays stopped until Play after a Store ([Remote Enable](06-remote-enable.md#midi-timing-while-remote-is-on)).
- Which processor the card file reaches ([firmware chapter](08-firmware-and-updates.md)).
- C.V. Samp mode mapping ([Preset Manager](05-preset-manager.md#pulse-input-modes)).
