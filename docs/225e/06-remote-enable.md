# Remote Enable and system behaviour

## What Remote Enable does

Remote Enable connects a module to the preset system. A lit red LED means connected. With Remote on, the module obeys the Preset Manager's Store and Recall (and Copy, Exchange, backup and restore). With Remote off, it ignores them.

On the 225e itself the MIDI processor handles those commands only while Remote is on. The Preset Manager's Global page can switch every module's Remote on or off at once ([Global settings](05-preset-manager.md#remote-status-display-contrast-base-channel)).

**Confirmed by firmware:** the module's Remote setting gates the whole set of preset commands (Recall, Save, block move, exchange). The Remote button toggles it on a tap. The bus Remote-on message also tells the MIDI processor to forward MIDI realtime bytes to the bus, and a Remote-off message clears only the Remote flag, so realtime forwarding continues.

## Reading the firmware version

A sustained press of a module's Remote Enable switch shows its firmware version, and its module ID where it has one, on the Preset Manager's LCD. On the 225e's MIDI processor the hold is about 0.2 s when idle. The firmware sends a version message. The version of this build is **30.9C2**.

Exceptions in Buchla's guide: the Preset Manager has no Remote switch, so you press its **select** switch; the 281h uses the quadrature switch; the 281e uses Quadrature A-B for the upper computer and C-D for the lower; the 256e uses the A breakpoint switch for the top computer and C for the lower; the 285e has two computers with different software and uses the reference select switches; the 225h does not report its firmware version.

## MIDI timing while Remote is on

> [!WARNING]
> With Remote on, the MIDI processor runs Save, Recall, Copy and Exchange in the same loop that parses MIDI. While one of them runs, no MIDI byte is parsed, so the 225e's own clock divisions stop and no clock reaches the bus. When it finishes, the queued clocks come out in a burst.

Measured in an emulator (not on hardware):

| Operation | Pause |
|---|---|
| Save | about 66 ms (about 122 ms for a preset that crosses a flash page) |
| Recall, Copy, Exchange | about 227 ms, then four fine-tune messages |
| Backup, Restore | several seconds |

The Save pause is flash hardware time. The Recall delay is a fixed wait that the firmware always runs. With Remote off the main loop never pauses this way. If a sequencer gets out of step when you change presets, try with Remote off on the 225e. At very high MIDI byte rates the 30-byte input buffer can overflow during the wait and then it throws away what it holds.

> [!IMPORTANT]
> **Needs verification:** a report that the clock stays stopped until Play is pressed again after a Store. The firmware analysis could not find a path that causes it: the running state is cleared only by a MIDI Stop, a panel key or a reset. Check on a module whether the 225e's own clock output resumes by itself after about 0.1 s.

## Edited LED

A module in Remote sends a message to the Preset Manager when you change a knob or switch. The Preset Manager lights an "edited" indicator that clears at the next Store or Recall it makes. Details in [The Preset Manager](05-preset-manager.md#select-store-and-recall).
