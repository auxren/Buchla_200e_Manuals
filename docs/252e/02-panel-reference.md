# Panel reference

This chapter lists the controls of the 252e by the names Buchla's 200e User's Guide uses for the panel legends. The guide has no numbered panel drawing in the pages used for this manual, so the controls are grouped by function, not by position.

> [!IMPORTANT]
> **Diagram needed:** a labelled panel diagram showing the ring display, the three clock sections with their assign knobs and buttons, the CV EDIT section, the PULSE OUTPUTS section, and the cell, beats/cycl and pattern # encoders.

## Inputs and displays

The firmware counts six panel encoders, 21 buttons and three analogue pots. The guide's controls fall into these groups.

| Control or display | What it does | See |
|---|---|---|
| Ring display | Shows the cells of the current ring in red, green and blue. One of five layers is shown at a time. | [Editing cells and pulses](04-editing-cells-and-pulses.md#display-layers) |
| Play cursor | Moves around the ring that is being performed. | [Rings, clocks and sync](03-rings-clocks-and-sync.md) |
| Edit cursor | White, blinking. Marks the cell being edited in cell edit mode. | [Editing cells and pulses](04-editing-cells-and-pulses.md#editing-cells) |
| Segmented displays | Show BPM, the number of cells in the selected ring, Euclidean pulse counts, CV values and messages such as `in`, `oFF`, `S rc` and `S tr`. | Where each is used |

## Transport and tempo

| Control | What it does |
|---|---|
| play/stop | Starts and stops the performance. |
| reset | Forces all active rings to resynchronise at cell 1. |
| MASTER BPM | Turn to change the tempo (blinks until applied); push to apply. Hold the push to reach the MIDI clock choices. |

## Clock assignment and sync

| Control | What it does |
|---|---|
| assign knob | Chooses the ring a clock will drive. A blinking LED shows the pending ring. |
| assign button | Applies the pending assignment. |
| assign / Δt | When neither sync LED is lit, hold a clock's button to put that clock into time-scaling mode. |
| clock knob | In time-scaling mode, scales the master tempo, 0.5x to 3x. |
| ring-number LEDs | Unblinking yellow shows the current assignment; blinking shows a pending one. |
| sync | Cycles the synchronisation method: `on 1`, `on cycl`, or neither. |
| CV input beside the assign knob | Selects the ring by voltage. |
| pulse input beside the assign button | Starts the assignment on a pulse. |

## Cell selection and Euclidean rhythms

| Control | What it does |
|---|---|
| cell encoder | Moves the edit cursor around the current ring. Push and turn to select a range. Hold paste or clear and turn to repeat those actions into successive cells. |
| beats/cycl encoder | Switches rings. The segmented display beside it shows the number of cells (beats) in the selected ring. |
| RHYTHM SELECT | Switches between user-defined editing and Euclidean generation. |
| pattern # encoder | In Euclidean mode, steps through the patterns for the ring. The display to its left shows the number of pulses. |

## Pulse editing and output

| Control | What it does |
|---|---|
| edit | Enters or leaves cell edit mode. Its LED lights in edit mode. |
| red, green, blue buttons | Add or remove that colour's pulse on the selected cell. They also act as modifiers for other controls. |
| pulse duration knob | Sets the length of the cell's pulses, from a transient up to the whole cell. |
| behind/ahead knob | Moves the cell's performance later or earlier than its place in the sequence. |
| cell subdivide button | Adds extra pulses inside the cell, up to 7. |
| cell subdivide knob | Distributes those pulses in time. Zero is an even spread. |
| phase knob | Rotates the data of the current display layer around the ring, one cell at a time. |
| copy | Copies all of the selected cell's data. |
| paste | Pastes into the selected cell. Only the current display layer is pasted. |
| clear | Erases data in the selected cell. Only the current display layer is cleared. |
| PULSE OUTPUTS | Four output jacks with LEDs: red, green, blue and **sub-div**. |

## CV editing

| Control | What it does |
|---|---|
| select (CV EDIT) | Chooses which of the six CV outputs to edit. |
| CV EDIT encoder | Sets the selected output's value for the selected cell. Push for fine tuning, push again for coarse. Push and hold for MIDI capture. |
| CV output LEDs and jacks | Six outputs. |
| Display layer button | Chooses among the five ring display layers. |

> [!NOTE]
> The guide's pages describe the display-layer selector as a section of the panel but do not name its button. It is called the display layer selection area here.

## Remote Enable

The **Remote Enable** button works as on other 200e modules: it enables the module to follow the preset manager and, held for about a second, reports the firmware version on the bus. See [Presets, backup and the bus](07-presets-and-bus.md).
