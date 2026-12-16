# Overview: two processors, one panel

## What the module is

The 225e shares one front panel between two jobs that run on two separate processors.

| Processor | Name in the release folders | Current community build | Job |
|---|---|---|---|
| MIDI processor | 225E | **30.9C2** | Reads MIDI input; makes note pulses, pitch, velocity and controller voltages; forwards MIDI to the internal bus; clock divisions; carries out the system's preset commands for its own settings |
| Storage processor | 225S | **32.3C1** | The Preset Manager: stores and recalls system presets, names them, sends the Remote Enable command to all modules, copies and exchanges presets, formats and uses a memory card, recalls the last preset at start-up |

Each processor has its own firmware file and its own version number. They are loaded separately: an update of one does not touch the other, and you can run any combination of versions. Check each after loading. See [Firmware and updates](08-firmware-and-updates.md).

> [!NOTE]
> Buchla's guide speaks of the "MIDI decoder" (225e) and the "Preset Manager (225e or 206e)" as if they were two modules sharing a panel. In the firmware they are the two processors listed above. The 206e carries the same Preset Manager.

## What each processor does

### MIDI processor (225E)

- Is the only processor with a MIDI input (31,250 baud). MIDI Out is not implemented.
- Assigns incoming MIDI channels to busses: note busses A to H and controller/clock busses J, K, L, M, N and P. See [The MIDI decoder](03-midi-decoder.md).
- Sends note, pitch bend and clock information to other modules over the internal bus on busses A to D. See [The internal bus and module ID](04-internal-bus.md).
- Forwards every realtime MIDI byte (clock, start, continue, stop) to the bus when the module is in Remote. See [Remote Enable](06-remote-enable.md#midi-timing-while-remote-is-on).
- Stores its own settings when the Preset Manager sends a Save, and restores them on a Recall.

### Storage processor (225S)

- Has no MIDI input of its own. MIDI program changes reach it as messages from the MIDI processor.
- On power-up it shows a start-up sequence, polls the system for modules, enables their Remotes and recalls the previous preset.
- Holds up to 30 presets and runs the Select, Name and Global pages. See [The Preset Manager](05-preset-manager.md).
- Does the memory-card work: format, backup and restore.

## Who needs which firmware

- To change anything about how MIDI is received or decoded, update the MIDI processor.
- To change anything about preset storage, naming, card or the Global pages, update the storage processor.
- The community builds of both fix an encoder bug (lost knob clicks). The MIDI processor build 30.9C2 also adds a range check on the bus Copy and Exchange commands. See [Firmware and updates](08-firmware-and-updates.md).

> [!WARNING]
> Both community builds are release candidates that have not yet been run on a module. Take a backup first and read the [firmware chapter](08-firmware-and-updates.md).
