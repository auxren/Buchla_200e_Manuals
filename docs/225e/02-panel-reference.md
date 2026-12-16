# Panel reference

The 225e has one LCD (two lines of sixteen characters), a data knob (an endless encoder) and several buttons. The MIDI decoder and the Preset Manager both use the same display and knob, so which page you see depends on which function you are in.

> [!IMPORTANT]
> **Diagram needed:** a labelled front-panel drawing of the 225e showing the LCD, the data knob, the cursor buttons, the bus select button and LEDs, the DATA mode switch with its Select, Name and Global LEDs, Store, Recall, Last, Next, MIDI Reset and Remote Enable.

## Controls

The names below are the legends Buchla's guide uses.

| Control | What it does |
|---|---|
| Data knob (data wheel) | Changes the field under the cursor: MIDI channel, transpose, bus number, preset slot, characters of a name and so on. |
| Cursor buttons (Last, Next) | On the MIDI pages the guide calls them cursor buttons and uses them to move between fields; whether they carry the Last and Next legends there is not stated. On the Preset Manager pages, Last and Next recall the previous or next preset instantly, and in Name mode they move the character cursor. |
| Bus select | Chooses which of the busses A to H and J to P the LCD edits. An LED shows the selected bus. |
| DATA (mode switch) | On the Preset Manager, cycles through the pages: Select, Name, then the Global pages. |
| Store, Recall | Store the current system state into the selected slot, or recall that slot. |
| MIDI Reset | Returns the module's voltages and internal parameters to their starting values. |
| Remote Enable | Connects or disconnects this module from the preset system. A lit red LED means connected. A longer press shows the module's firmware version. |
| Disp | Not a button but a field on the first Global page: LCD contrast. |

The firmware reads the panel buttons through resistor ladders and decides between a tap and a hold by counting passes of its main loop, not by time. A press held for longer than about 0.2 seconds when the module is idle counts as a hold. A hold on the Remote Enable button shows the version; a shorter tap toggles Remote. See [Known issues](09-known-issues.md#tap-or-hold-on-one-button).

## Display pages seen on the module

These are the on-screen layouts the firmware contains; the examples show fields for each page type.

| Page | Example | Where described |
|---|---|---|
| Note bus (A to D) | `Bus:A Ch:15 Poly` / `Tr:24 Ft:75 Vl:/` | [Note busses](03-midi-decoder.md#note-busses-a-to-h) |
| Note bus (E to H) | `Xpose:+24 Vel:/` | same |
| Controller bus (J to P) | `Bus:J Channel:15` / `Cntrllrs:PW:125` | [Controller busses](03-midi-decoder.md#controller-busses-j-to-p) |
| Clock | `Bus:J Chan:Clock` / `Div: 1/4 : 3/8` | [Clock divisions](03-midi-decoder.md#clock-divisions) |
| Select | preset number and name on line 1, memory slot on line 2 | [Select](05-preset-manager.md#select-store-and-recall) |
| Global 1 | `Rem Stats Disp:2` / `Base Channel: 16` | [Global settings](05-preset-manager.md#global-settings) |
| Global 2 | `<- Last  Next ->` / `Format Card` | same |
| Global 3 | `16-30 to 1-15` / `Copy Exchange` | [Copy and Exchange](05-preset-manager.md#copy-and-exchange) |
| Global 4 | `Restore from Crd` / `Backup to Card` | [Memory card](05-preset-manager.md#memory-card) |

## Jacks

The MIDI decoder's pulse, pitch, velocity and controller outputs are banana jacks: red for note-on pulses on busses E to H, blue for pitch CV and green for velocity CV, according to Buchla's guide. See [Patching versus the internal bus](04-internal-bus.md#patching-versus-the-internal-bus).

> [!IMPORTANT]
> **Needs verification:** the exact count and position of the output jacks per bus, and which jack carries the 10 V clock-division pulse. The guide describes the colours but gives no per-bus table, and the firmware notes do not cover the panel jacks.
