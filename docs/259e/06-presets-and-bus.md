# Presets, Remote Enable and the bus

## Presets

The 259e stores **30 presets**. Buchla's guide numbers them 1 to 30 on the preset manager; on the bus they are slots 0 to 29, so the preset shown as 10 is slot 9. A preset holds the whole state of the module:

- the position of all twelve knobs,
- the sync mode, modulation waveform, modulation range and modulation destination,
- which side TIMBRE is editing, and the red and green timbre numbers,
- *New in 31.2C9:* the timbre scan mode flag (see [Timbre scan mode](05-timbre-scan-mode.md#presets)).

A preset does not hold Remote Enable, a stored pitch calibration, the custom table map, or the Twisted or Original choice. A preset stores timbre numbers, not tables.

All 30 presets live together in one block of the module's flash memory. Preset 0 is also the **power-up preset**: the module recalls it at start-up.

### Storing and recalling

Presets are stored and recalled from a preset manager such as a 225e or 206e, or from a program on the bus, with Remote Enable on. Buchla's guide describes the manager's workflow: choose a memory location with the data wheel and press store, which reads the current state of every remote-enabled module into that location; choose a location and press recall to restore it. The guide also says the manager's "last" and "next" switches, or pulse inputs, can step through presets, which can make chains of presets, and that you can leave a module out of a store or recall by switching its Remote Enable off, which is useful for making variations of one preset. The firmware agrees that the module only stores and recalls from the bus while Remote Enable is on.

> [!WARNING]
> A SAVE rewrites the whole bank of 30 presets, which takes a moment and briefly interrupts the sound. A power loss in that moment can lose all 30 presets, after which the module starts with a default bank. This is Buchla's original design and is unchanged. Keep a backup. The stored Twisted or Original choice, the calibration slots and the custom table map are written in another way and are not exposed to this.

### After a recall: the knobs catch up

A knob cannot show the value of a recalled preset. Buchla's guide says the sound is the stored, underlying value, and that when you move a knob the value changes faster or slower than normal, in the direction you turned, until the knob position and the stored value agree. The firmware does this: it moves the stored value by the knob's movement, scaled into the parameter's remaining range, so that both ends of each parameter stay reachable and the value does not jump. For a short time after a load the knobs are locked out altogether, so that the preset is not disturbed.

## Remote Enable

The REMOTE button's state decides whether the module takes part in the central preset library. When Remote Enable is on, the module accepts the bus commands RECALL, SAVE, Copy, Exchange, bus MIDI, and card BACKUP and RESTORE. When it is off, those commands are ignored. The guide says a red LED signifies a connection.

- **Tap** REMOTE: toggles Remote Enable.
- **Hold** REMOTE for about 0.4 s:
  - If a preset manager has started polling the module, it announces its version on the bus (the manager shows it, with the module ID, on its display).
  - Otherwise, the hold **saves the current settings to preset slot 0** and resets the module's bus connection. The community release notes say this is Buchla's behaviour and is unchanged.

> [!NOTE]
> Buchla's 200e User's Guide says a sustained press of the remote enable switch, about two seconds, displays the software version and the module ID on the preset manager. The firmware acts at about 0.4 s. The guide does not mention the save to slot 0 that happens when no manager is polling.

> [!WARNING]
> Holding REMOTE with no preset manager attached overwrites preset slot 0.

After power-up or a preset recall, the first knob or button edit turns Remote Enable on by itself if no preset manager has started polling. This is Buchla's behaviour and is unchanged. So a module that has never been polled can become recallable without you pressing REMOTE.

> [!IMPORTANT]
> **Needs verification:** how the REMOTE LED behaves: whether it shows an edited flag before the first poll as well as Remote Enable afterwards.

## Module ID

Each module on the bus has an ID, because you can have several of the same kind (the guide mentions up to four 259e). **Two DIP switches on the back** set the ID to A, B, C or D. Buchla's guide says to change the switches, reboot, and hold REMOTE to display the change on the preset manager, and to give each oscillator in a system its own ID. The firmware agrees: the switches give the module its bus address, **0x28 to 0x2B**.

The module ID also decides which MIDI channel the module answers to (see below). Presets are saved with the module and its ID, so a backup of one module restores correctly only to a module with the same ID.

## MIDI on the bus

A module with Remote Enable on decodes MIDI messages that a bus master sends on the 200e bus. Buchla's guide says it decodes the pitch of note-on messages from a 225e, 226h or 218e, and responds to pitch bend. The firmware does the following:

| Message | What the 259e does |
|---|---|
| Note on | Sets the principal pitch from the note number. Velocity is ignored. In sync state 3 it also restarts the modulation oscillator |
| Note off | Nothing. Notes latch; there is no gate |
| Pitch bend | Added to the principal pitch. Applied only while Remote Enable is on |
| Controller 31 | Transpose of the principal pitch |
| Every other controller, and clock, start and stop | Ignored |

The four module IDs answer to master channels 1 to 4 (ID A to channel 1 through ID D to channel 4), and every module answers to a message sent to all channels. This is read from the firmware and has not been tried on a bus.

The note scale is A-anchored: bus note 9 is A0 and bus note 57 is A4 at 440 Hz. Usable notes run from A0 to G8, eight octaves. Notes above that clamp to the top of the range, about 93 cents sharp of the note they should give, so keep notes in range.

> [!IMPORTANT]
> **Needs verification:** whether the note number a bus master sends is a standard MIDI number or one offset by 12. The module's converter is clear; what masters send is not. Test by sending MIDI note 60 with nothing patched: 261.63 Hz means a plain MIDI note number, 523.25 Hz means the master's number is 12 lower than the module expects.

Notes played from the bus sit flat of the ideal pitch: within 7 cents above A3, growing to about 49 cents in the lowest octave. See [Known issues](10-known-issues.md#bus-pitch-and-the-low-octaves).

## BACKUP and RESTORE

A preset manager can BACKUP the module's presets to a memory card and RESTORE them. Buchla's guide recommends a backup before reprogramming a module, and says a backup lets you move a module's contents to another system, provided the module IDs match.

- A BACKUP writes the whole bank, 30 presets of 33 bytes, in slot order, 990 bytes with no header, to the card at the address the manager supplies.
- A RESTORE reads 990 bytes back and replaces the whole bank.

> [!WARNING]
> **BACKUP and RESTORE do nothing unless Remote Enable is on, but the module still reports the transfer as finished.** A manager that trusts the "complete" message cannot tell the difference. Turn Remote Enable on and check the backup afterwards. The 259e's card transfers also have no time limit on the card or bus: a card that stops answering mid-transfer can still freeze the module, and the audio engine is paused during the transfer.

A program that captures a BACKUP should check that it received exactly 990 bytes. A capture that ends early can still report success, and a short capture silently shifts every preset after the break.

## Copy and Exchange safety notice

> [!WARNING]
> **Notice (2026-12-04): bus Copy/Exchange commands can damage flash.** The 200e bus preset commands Copy (0x07) and Exchange (0x08) carry slot numbers that Buchla's firmware never range-checks. A corrupted bus frame, for example one cut short by noise or a misbehaving device, can be read as one of these commands by every module that has Remote Enabled. On a 259e running stock 31.2 or 31.2C3, the community notes say it could rewrite presets and slots beyond the bank, and wipe or scramble the bank. 31.2C9 range-checks the slot numbers and drops cut-short frames.

In 31.2C9:

- A frame cut short on the bus is rolled back out of the module's receive memory, so only whole frames remain.
- A frame whose length or source does not fit its command is dropped: RECALL and SAVE must be 4 bytes, Copy 7, Exchange 6, card BACKUP and RESTORE 7, bus MIDI 7 or 8.
- RECALL and SAVE with a slot of 30 or more are ignored.
- Copy and Exchange are carried out only if the first slot is not after the last, the last slot is 29 or less, and the destination ends at slot 29 or before. Anything else is ignored and nothing is written, with no error reply.

Copy and Exchange within the bank behave as before. The frames normally sent by a Xenomorpher, a WPM, a Bus Buccaneer and Buchla's own managers already have the right length. *New in 31.2C9.*

The cut-frame handling was observed during many hours of bus MIDI from a device that cuts about 2 to 3 percent of its frames short, with no freeze. The range checks themselves were verified only in an emulator and have not been sent to a 259e as out-of-range frames.

> [!WARNING]
> Do not send an out-of-range Copy or Exchange to a module that is not running 31.2C9.

For modules without a fixed build, turn Remote off when you are not using bus preset functions, avoid sending bus MIDI on a busy bus, and keep backups.

## Bus messages from the panel

The module sends a short reply when it is polled or queried (the QUERY reply carries just its own address), a poll reply after an edit while a manager is polling, and the version announcement when REMOTE is held. No bus command makes it send its version; only the panel does. The module reports **31.2C9**.
