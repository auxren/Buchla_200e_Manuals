# The Preset Manager

The Preset Manager is the storage processor's job. It holds up to 30 presets. Each preset records the settings of every module that has Remote Enable on. The settings are kept inside each module; the Preset Manager sends commands (save, recall, copy, exchange, backup, restore) over the bus and holds the preset names and the card.

## How it works

Each 200e module has its own processor that reads its knobs and switches. When the Preset Manager sends Store with a slot number, each remote-enabled module saves its state against that number. When it sends Recall, they restore it. Because every module in Remote responds, a preset acts as a global preset for the system. A preset is recalled by transmitting its number to all modules.

If you want a module to stay out of storing and recalling, switch its Remote off. This is useful for making variations on one preset: a module not in Remote keeps its panel.

## Knobs that do not match the recalled value

A knob without a motor cannot show a recalled value. The module uses the recalled (virtual) value for sound while the panel position differs. When you move the knob, the virtual value changes faster or slower than normal, in the direction you turned, until it catches up with the knob position. Some modules use an older knob catcher, which does nothing until you reach the stored value. Switch settings are simpler: LEDs show their true state.

## Select, store and recall

Press DATA until the Select LED shows. Line 1 shows the current (last recalled) preset number and its name if it has one; line 2 points to a memory slot (1 to 30), chosen with the data knob.

- **Store:** with Remote enabled on the modules you want, choose a slot and press Store. The current state of those modules is written to the slot. Moving knobs afterwards does not change the stored values until Store is pressed again. An LED shows that the current preset has been edited and not stored.
- **Recall:** choose a slot with the knob and press Recall. The slot becomes the current preset and the system assumes its state.
- **Last and Next** recall the previous or next preset immediately.
- **Pulse inputs** can do the same; see [Global settings](#global-settings). This lets you chain presets.

On the firmware side, the edited LED comes from a message that modules send when a knob or switch has been moved. The Preset Manager makes the LED blink, and the next Store or Recall from the Preset Manager clears it. A module that is not in Remote does not trigger it. **Confirmed by firmware.** The LED colour and exact label are **guide only**.

## Name

Press DATA to light the Name LED. Last and Next move the cursor along the name; the knob chooses each character. When you are done, return to Select. The character set contains upper and lower case letters, digits and the symbols ~ ! @ # $ % ^ & * ( ) - + = |.

## Global settings

Press DATA past Name to reach the Global pages. This section assumes the Primo version of the hardware and software, as the guide says.

### Remote status, display contrast, base channel

The first Global page reads `Rem Stats Disp:2` over `Base Channel: 16`.

- **Rem Stats:** with the cursor here, turning the knob sends a Remote on or off command to ALL modules at once. This is a convenient way to change the system's Remote state with one knob.
- **Disp:** the next cursor position sets the LCD contrast for both the Preset Manager and the MIDI decoder.
- **Base Channel:** the Preset Manager answers MIDI program changes on this MIDI channel. A blank disables the response. The MIDI processor receives the program change and passes it to the bus; the Preset Manager turns it into a Recall. **Confirmed by firmware** (the 0x0F program-change path); the blank setting is **guide only**.

### Pulse input modes

Press DATA again. The page reads `<- Last  Next ->` over `Format Card`.

- `<-Last_Next->`: the pulse inputs act like the Last and Next buttons. This is the simple choice and is recommended.
- `<-C.V._Samp->`: the left pulse input becomes a voltage input for random access to presets. When a pulse arrives at the left input, the voltage at that moment selects the preset. Buchla's guide says the results may vary and recommends Last/Next where possible.

> [!IMPORTANT]
> **Needs verification:** the voltage-to-preset mapping of C.V. Samp mode and which pulse input is the left one. Both text strings exist in the firmware, but the notes do not decode them.

## Memory card

### Format card

A new card must be formatted before use. Insert it in the memory socket, move the cursor to Format Card and turn the data knob. Formatting also erases the card.

> [!NOTE]
> Buchla's 200e User's Guide says turning the data knob formats the card. The firmware also contains an "Are you sure?" prompt (`last/NO next/YES`) and messages "No Card", "Crd Not Formattd" and "Done". Expect to confirm with Last (no) or Next (yes) before it formats. This comes from the screen text in the firmware, not from a test on a module.

### Backup and restore

On the page `Restore from Crd` over `Backup to card`, a full backup copies all parameters of all modules and their presets to the card. This is the simplest way to preserve a system. Reasons to do it:

1. Recovery after theft or damage.
2. Saving a module's contents before you reprogram its firmware.
3. Sharing a sequence with a friend: back up one module and restore it into another system, if the module ID is the same.

Backup and restore are long operations: the MIDI processor stops processing the knob for the whole transfer, which can take seconds, and clicks turned during it are lost. See [Known issues](09-known-issues.md#the-knob-pauses-during-long-operations).

> [!WARNING]
> Take a card backup before flashing any module. See the [firmware chapter](08-firmware-and-updates.md).

## Copy and Exchange

The page `16-30 to 1-15` over `Copy Exchange` moves presets or groups of presets. Select the range for the source and the range for the target, choose Copy or Exchange, and turn the data knob. Copy duplicates the source onto the target; Exchange swaps the two ranges.

The commands are carried out by each module in Remote: the Preset Manager sends the slot numbers on the bus.

*New in 30.9C2 (MIDI processor).* The MIDI processor now ignores a Copy or Exchange command whose slot numbers leave the 30 slots (last slot above 29, first after last, or destination range running past slot 29). Nothing is written. In earlier firmware such a damaged frame could overwrite memory outside the preset bank. Commands inside the bank behave as before. See [Known issues](09-known-issues.md#copy-and-exchange-range-check).

## Start-up

At power-up the Preset Manager displays "Primo Version", "Initializing", "Looking for / Module CPUs", "Polling system for modules", "Found n", "Enabling Remotes", "Recalling Previous Preset". The result is that the system comes up in the last preset you used. **Confirmed by firmware** (strings and the boot-recall routine).

> [!IMPORTANT]
> **Needs verification:** whether a module that is slow to start delays or misses the start-up recall. The firmware notes do not address this.
