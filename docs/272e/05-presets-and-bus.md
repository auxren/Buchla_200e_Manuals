# Presets, backup and the bus

## What a preset holds

The 272e stores its settings of pots and switches, and its station assignments, in the module's own memory, tied to a preset number. The preset manager (225e or 206e) recalls them. Up to 30 presets can be stored. The firmware keeps one 25-byte record for each of the 30 slots: for each tuner, its mode, a flag, its position in the station list and its tuned frequency.

> [!IMPORTANT]
> **Needs verification:** the guide says station assignments are stored in presets. The firmware also saves the station list when the list is stepped from the panel, which is separate from a preset SAVE. Whether the station list is part of each preset record or one list for all presets is not established by the documents available.

## Remote Enable

Press the "remote" switch to connect the module to the preset manager, or to disconnect it. A lit red LED means connected. A module that is not connected does not store or recall with the rest of the system, which is useful when making variations of one preset.

Hold the remote switch for a moment to have the module send its software version to the preset manager's display. The community build reports **31.0C3**.

## Storing and recalling

Store and recall are done at the preset manager, not on the 272e. Select a memory location from 1 to 30 and press store, or choose a preset and press recall. The first line of the manager's display shows the last recalled preset. The preset manager also has last and next switches, and pulse inputs, for recalling presets in sequence. Naming, global settings, formatting a card, copying and exchanging ranges of presets, and backup and restore from a card are described in Buchla's guide under the preset manager.

Because knobs have no motor, a recalled setting may differ from where a knob points. Buchla's guide describes a "knob catcher" that brings the real value into line as you turn the knob; some modules use an older version that does nothing until you reach the stored value. Which the 272e uses is not stated in the sources.

## The bus needs a "polling complete" message

> [!WARNING]
> After power-up the 272e acts on RECALL, SAVE, BACKUP and RESTORE from the bus only after it has received a *polling complete* message. Without it, a RECALL is silently ignored and the Remote LED can still look lit. This is how Buchla's firmware works and the community build does not change it.

- The Remote Enable message only lights the Remote LED. It does not allow bus preset commands.
- The Remote button cannot allow them either until polling complete has been received.
- Buchla's Wireless Preset Manager sends it about two seconds after its own power-up when its "poll on start" setting is on.
- On a bus with no preset manager, the bus master must send it. The Xenomorpher firmware from Xenomorphicle commit 48938129 does this about eight seconds after boot when it sees no preset manager.

If no polling complete has arrived since power-up, the Remote LED can relight itself soon after you turn it off with the button. This is original behaviour.

## Copy and Exchange

> [!WARNING]
> Buchla's firmware never checked the slot numbers in the bus Copy and Exchange commands against the 30 preset slots. A damaged bus frame could therefore make the module write over memory outside the preset bank or loop forever erasing flash. *New in 31.0C3.* The module checks them and ignores any command whose slots leave the bank, with nothing written. Commands inside the bank behave as before. The check has not been run on a real module yet. See the [repository notice](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/README.md).

Turning Remote off when you are not using bus preset functions remains the safest setting.

## Backup to card and restore

The preset manager can back up the module's presets to a memory card and restore them. Take a backup before any firmware update. In 31.0C3 the waits during backup and restore that could freeze the module now give up after about a quarter of a second and the transfer continues, reporting a failure normally. *Changed in 31.0C1 and 31.0C2.*

## Bus collisions

*New in 31.0C2.* If a bus message is cut short, for example by two devices sending at once, the module throws away the partial message and reads the next complete one. Before, the module could become "deaf but sending". Collisions themselves still happen, and a message that collides is lost.
