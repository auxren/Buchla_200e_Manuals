# MIDI hardware connections

The 225e comes with a MIDI I/O panel. Neither MIDI Out nor USB is implemented on the 225e.

## Connecting MIDI In

Two ways, according to Buchla's guide:

- **The supplied panel and 10-pin cable.** Connect the panel to the back of the 225e with the 10-pin cable.
- **The 2-pin header.** Because only MIDI In is used, the 2-pin connection is enough. The 225e has pads for a 2-pin MIDI In header labelled P7. Pins 1 and 2 connect directly to pins 4 and 5 of a 5-pin DIN jack. The same applies to pins 1 and 2 of any header labelled for the 218e MIDI connection.

## Questions about other connector boards

| Question | Answer from the guide |
|---|---|
| Can I use the h-series blue "h-MIDI" board? | Yes, but only through the 2 pins labelled for the 218e, connected to the 225e header. The h-MIDI's 10-pin connector is not compatible with the 225e. The 2-pin route lets a 226h, a 225e and even a 225h run together (225h on USB, 225e on the 5-pin DIN). |
| Can I use the Easel's MIDI input? | Yes, on a newer Easel power supply, use the connector labelled "225h/e". It feeds either module. On an older supply, use pins 1 and 2 as for the 218e, with the 2-pin P7 header on the 225e. |
| Why are the 225e and 225h not always compatible on the 10-pin connector? | The first 225e pinout did not suit a proper USB implementation. When USB was added to the h-series cable, a new pinout was devised. The 225e I/O board does have footprints for USB that could be fitted later. |

The firmware reads MIDI at 31,250 baud, the standard MIDI rate. **Confirmed by firmware.** The wiring details are **guide only**; firmware cannot confirm them.

> [!IMPORTANT]
> **Diagram needed:** the P7 header and the 5-pin DIN pin 4 and 5 connections.
