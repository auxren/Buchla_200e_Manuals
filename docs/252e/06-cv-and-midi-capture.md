# CV editing and MIDI capture

> [!NOTE]
> This chapter is based on Buchla's 200e User's Guide, checked where possible against the firmware. The firmware evidence confirms the output scaling and that the module has eleven 12-bit DAC channels. The workflows are from the guide alone.

## Assigning a CV to a cell

1. Select the cell with the **cell** and **beats/cycl** encoders.
2. In the CV EDIT section, press **select** repeatedly until the CV output you want is selected.
3. Turn the encoder below **select** to set the value.

Push the encoder to switch to fine tuning, and push again to go back to coarse editing.

Up to six CV outputs can have different values on any one cell.

### Scaling

Typical Buchla oscillators use 1.2 V per octave, so 0.1 V is a half-step. The firmware agrees: its note table moves the output by 0.1 V per semitone, up to about 10 V, on a 12-bit converter. Its fine-tune table works out at roughly 1 mV per fine step, which is about one cent at 1.2 V per octave. That size is inferred from the tables and is not stated by the guide.

> [!IMPORTANT]
> **Needs verification:** the size of one fine-tune step and the exact top of the CV range. Check with a meter.

### The "none" value

The display shows `- -` for the special "none" value. It means "do not change the output". If a 4-beat ring has CV values only in cells 1 and 3, CV output 1 holds cell 1's value through cell 2, changes at cell 3, and holds that through cell 4. This lets you make two alternating pitches on a four-cell ring.

### Shared outputs

The six CV outputs are shared by all rings. Assigning the same output on two cells that play at the same time on different rings, from different clocks, gives an undefined result.

### Pulses and CVs are independent

Cells can have pulses without CVs, or CVs without pulses. Nothing in the module links them. The ring display shows both as R/G/B colours on different [display layers](04-editing-cells-and-pulses.md#display-layers) without implying a relationship.

## MIDI capture to CV

Notes arriving over the internal MIDI bus can be stored as CV values.

1. Make sure notes are being played on the internal bus.
2. In cell edit mode, **push and hold the CV EDIT encoder**. The display changes to `in`, and the LEDs for CV outputs 1 and 4 light.
3. In this mode the CV outputs are treated as **pitch/velocity pairs**: 1 and 4, 2 and 5, 3 and 6. Press **select** to cycle through the pairs.
4. A note received on **any MIDI channel** is converted to CV: its note number and velocity are stored in the selected cell's selected pair.

To fill successive cells, turn **cell** to select each cell and play a note for each. If you hold the **cell** encoder down, every note you play also advances the selected cell by one, so you can fill a ring by playing notes in sequence.

> [!IMPORTANT]
> **Needs verification:** how the guide's note-to-voltage conversion is scaled (for example, which note is 0 V) and how velocity maps to voltage. The guide does not say. Capture a few known notes and measure.
