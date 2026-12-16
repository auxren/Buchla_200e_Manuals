# Rings, clocks and sync

> [!NOTE]
> This chapter is based on Buchla's 200e User's Guide. The firmware evidence available does not cover the clock engine, so none of it has been checked against the firmware.

## Rings

The 252e has eleven concentric rings. The guide refers to a ring by its number of cells, for example "the 4 beat ring" or "ring 16", and the segmented display next to the **beats/cycl** encoder shows the number of cells in the ring you have selected. Turn **beats/cycl** to switch rings.

> [!IMPORTANT]
> **Needs verification:** the guide does not list the cell counts of the eleven rings in the pages used here. Check the available ring sizes on a module by turning beats/cycl through its range.

A ring only plays while a **clock** is assigned to it. A cell that has data but whose ring has no clock stays silent.

## The three clocks

There are three clocks: the master clock, which runs at the tempo shown on the MASTER BPM display, and two more. Each clock is assigned to one ring at a time. This is how you get two- and three-part polyrhythms: give different rings to different clocks, so that rings of different lengths cycle against each other.

### Setting the tempo

Turn **MASTER BPM**. The number blinks while it differs from the running tempo. Push the knob down to apply it. The default is 120 BPM.

### Assigning a clock to a ring

- The ring-number LEDs show the assignments. An unblinking yellow LED is a clock's current ring; a blinking LED is a pending one.
- Turn the clock's **assign** knob until the blinking LED reaches the ring you want, then press its **assign** button. The LED blinks faster to show the change is waiting.
- The change happens the next time the ring that the clock is currently driving reaches its cell 1. You then see the play cursor jump to the new ring.

You can also choose by voltage and pulse. The CV input beside the assign knob selects the ring, and a pulse at the pulse input beside the assign button starts the assignment. The ring is read when the button is pressed or the pulse arrives, not afterwards. If the CV changes, or you turn the knob, before the current ring reaches cell 1, the ring that is assigned may differ from the one you first selected.

## Synchronisation

Press **sync** to change the method. The sync LEDs show which one is active.

| Sync | What it does |
|---|---|
| on 1 | Cell 1 of all active rings happens at the same moment. The master clock runs at the BPM shown, and the other two clocks run their rings as fast or as slow as needed to get back to cell 1 together. |
| on cycl | All cells advance at the same rate, so rings of different lengths drift in and out of alignment. |
| neither LED lit | The clocks are not synced. Each clock can be time-scaled. |

### Time scaling

With neither sync LED lit, hold a clock's **assign / Δt** button. The green LED lights and the clock's knob scales the master tempo between 0.5x and 3x. The knob's CV input scales it the same way.

### Resynchronising

Press **reset** to force all active rings to return to cell 1 together.

> [!IMPORTANT]
> **Needs verification:** how the clock knob and its CV combine when both are in use, and whether time scaling needs the clock to be assigned to a ring first. The guide does not say.

## MIDI clock

The 252e can receive and send MIDI clock over the internal bus. Push and hold **MASTER BPM**: the display changes to `oFF`. Turn the knob to choose `S rc` (sync receive) or `S tr` (sync transmit), and to return to `oFF`.

- To receive, send MIDI from outside through a 225e, or through the USB Firmware Card in its USB MIDI mode (called 225m).
- To transmit MIDI clock from the 252e to a computer, the card can again be used.

> [!IMPORTANT]
> **Needs verification:** the guide describes the clock messages as travelling over the internal bus but does not say how many clock pulses per quarter note the 252e sends or expects, or what happens to the BPM display while receiving.
