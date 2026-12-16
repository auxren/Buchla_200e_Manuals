# Editing cells and pulses

> [!NOTE]
> This chapter is based on Buchla's 200e User's Guide. The firmware evidence for the 252e covers only how it reads knobs and buttons (see [Known issues](09-known-issues.md)), so none of the editing workflows below could be checked against the firmware.

## Editing cells

Press **edit**. The edit LED lights and a white, blinking edit cursor appears on the ring display. Turn the **cell** encoder to move the cursor around the current ring. Turn **beats/cycl** to switch rings; the display beside it shows the ring's number of cells.

## Adding and removing pulses

1. Select the cell with the edit cursor.
2. Press **red**, **green** or **blue**. The cell lights in that colour and the matching LED in the PULSE OUTPUTS section lights.
3. Pressing a second colour adds to the cell, and the colours mix on the ring display.
4. Press the same colour button again to remove that pulse.

### Filling by turning

Hold one or more of the **R/G/B** buttons and turn the **cell** encoder to fill the cells you pass with those pulses.

### Pulse length and timing

- **pulse duration** sets how long the cell's pulses last, from a short transient up to the whole length of the cell at the current tempo.
- **behind/ahead** makes the cell perform late or early relative to its position in the sequence.

### Cell subdivide

The cell subdivide button adds up to 7 extra pulses that play within the cell. Each press raises the count. The knob next to it spreads them in time: zero spaces them evenly, and higher values group them closer together and push them toward the end of the cell. Subdivide pulses always come out of the **sub-div** jack, not the red, green or blue ones.

### Phase

The **phase** knob rotates the data of the current display layer around the ring, forwards or backwards, one cell at a time. See [Display layers](#display-layers).

## Copy, paste and clear

| Action | Result |
|---|---|
| copy | Copies everything in the selected cell: pulses, pulse timing and CV assignments. It always copies all layers. |
| paste | Replaces the selected cell's data with the last thing copied, for the current display layer only. |
| hold paste, turn cell | Repeats the paste into successive cells. |
| clear | Erases the selected cell's data, for the current display layer only. |
| hold clear, turn cell | Repeats the clearing into successive cells. |

Copy is not selective. Paste, clear and phase are: they act only on the data of the current display layer.

### Copying and pasting a range

Push and hold the **cell** encoder while turning it to select a range of cells to copy. When you paste a range, the data goes forwards from the current cursor if you turned clockwise to select the range, or backwards if you turned anticlockwise.

### Using R/G/B as modifiers

The red, green and blue buttons restrict an operation to part of a cell's data. They can be combined in any way.

- In the pulses layer, hold **red** and turn **cell** to fill cells with red pulses.
- Hold **red** and **clear** and turn **cell** to remove only the red pulse from each cell.
- In the CV 1-3 layer, hold **green** and press **clear** to remove only CV 2 from the selected cell.
- To clear a whole ring, hold **clear** and turn **cell**.
- The modifiers also work with **phase** and **paste**, so you can transform part of a layer only.

## Display layers

The ring display shows one layer of cell data at a time, using red, green and blue. Think of the layers as in an image editor.

| Layer | What it shows |
|---|---|
| pulses | Red, green and blue pulses in cells. This is the view at power-up. |
| cv 1-3 | Whether CV outputs 1, 2 and 3 have a value in each cell, as R/G/B. |
| cv 4-6 | The same for outputs 4, 5 and 6. |
| subdiv | Cell subdivide pulses, shown as red. |
| all | Every layer superimposed, so you can see which cells are empty and which are occupied. |

Layers matter for editing: paste, clear and phase act only on the current layer. For example, with **subdiv** shown, **clear** erases only the subdivide pulses. To copy the CV data of outputs 1 to 3 from one ring to another, select cv 1-3 and paste there.

### Rhythm, pitch and velocity separately

Because phase acts on one layer, you can shift the rhythm against the pitch and velocity data. With the pulses layer shown, turning phase shifts the rhythm in relation to the pitch and velocity values stored in the cells. Combined with [randomize](05-euclidean-and-randomize.md#randomize), this gives quick variations.

### Example: three synth voices

The guide suggests this arrangement.

| Ring | Pulse | Pitch CV | Velocity CV |
|---|---|---|---|
| 4 | red | 1 | 4 |
| 7 | green | 2 | 5 |
| 16 | blue | 3 | 6 |

Three rings, each carrying one pulse colour, give three note triggers. CV outputs 1 to 3 carry pitch and 4 to 6 carry velocity. Each kind of data lives on a different display layer.

> [!WARNING]
> The six CV outputs are shared by all rings. If two cells on different rings, driven by different clocks, set the same CV output at the same moment, the result is undefined.
