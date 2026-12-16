# The internal bus and module ID

## Patching versus the internal bus

With patch cables, a typical 225e setup takes note-on pulses from busses E to H (red banana jack) to the pulse input of a 281e, pitch CV (blue jack) to an oscillator, and velocity CV (green jack) to the velocity input of a 292e.

The internal bus saves those cables. Busses A to D are carried over the 200e system bus to the modules that respond to MIDI. Note-on goes to a 281, velocity to a 292, accurate pitch to oscillators such as the 259e or 261e.

## Which modules respond

According to Buchla's guide, the modules that react to messages on the internal busses are the 259e, 261e, 281e, 281h, 292e, 292h, 223e, 250e, 251e and 252e. The 226h can also send note messages on them. The firmware notes confirm two details: the 250e acts on clock, start, continue and stop, and the 292e acts only on Note On and ignores clock messages.

What the internal bus can carry:

1. Note On and Off, to a 281e or 281h whose module ID is A.
2. Velocity, to a 292e or 292h whose module ID is A.
3. Pitch and note number, including pitch bend, to every 259e and 261e according to its module ID.
4. MIDI clock, to the 223e, 250e, 251e and 252e.

## Assigning a bus A to D

- Up to four 259e or 261e oscillators can be assigned to the four busses. The oscillator's module ID must equal the bus name (A to D).
- One 292e (four sections) and one 281e (four sections) can use the A to D busses if their module ID is A. Here the module ID is not the bus name: busses A to D correspond to the sections from top to bottom of that one module.

> [!NOTE]
> A 225e that has Remote switched on forwards MIDI realtime bytes to the bus; see [Remote Enable](06-remote-enable.md#midi-timing-while-remote-is-on). The firmware sends MIDI over the bus as frames with command 0x0F; the Preset Manager uses the program-change form of these frames to recall presets.

## Module ID

The Preset Manager and the internal bus talk to each module independently. Each module knows its type. If you have several of one kind (up to four 261e, for example) each needs a module ID so that they can be told apart. Module IDs also matter for memory-card backups, so that each module's data is identified.

- DIP switches on the back of such modules set the ID. If you bought the module in a system, they were set at the factory.
- Modules that are half of a pair, such as the 292h and 281h (half of a 292e or 281e), need their own unique IDs if the h and e versions are in one system.
- Modules with the same ID do not overwrite each other's presets (they are stored in each module), but a memory-card backup cannot tell them apart. To back up a system with duplicate IDs you must switch Remote off for the conflicting modules and use a second card.
- Hold a module's Remote Enable button to read its ID together with its firmware version on the Preset Manager's LCD. Exceptions exist: see [Reading the firmware version](06-remote-enable.md#reading-the-firmware-version).

> [!IMPORTANT]
> **Needs verification:** the module ID list the Preset Manager shows during its start-up poll. The firmware text lists module types and letters (for example 259 A to D, 261 A to D, 292 A to D) but the manual cannot confirm how each is shown without a module.
