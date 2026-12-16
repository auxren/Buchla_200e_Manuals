# Timbres and waveshaping

## How the waveshaper works

The principal oscillator's sine wave is not sent to the output. At every sample the sine's value is used to pick a position in a **transfer table** of 2048 entries, centred on the middle entry, and the table's value at that position is the output sample. Two tables are read at once, one for the **green** side and one for the **red** side, and the two results are blended by **morph**.

Two knobs matter most:

- **Warp** sets how wide a window of the table the sine sweeps. A small window stays near the middle of the table and sounds close to a sine; a wide window reaches the ends of the table and gives folding and added harmonics.
- **Morph** crossfades between the red and green results.

The shape of the table decides the timbre. That is why the only waveform stored as such in the module is a clean sine; all the variety comes from the tables.

## Timbres, and the green and red sides

Each side has eight **timbres**, numbered 0 to 7 in the firmware:

| Timbre | What it is |
|---|---|
| 0 | A transfer curve computed by the firmware (a "nibble swap" of the sine value), not a stored table |
| 1 to 4 | Four stored transfer tables per side |
| 5, 6, 7 | The three **memory bank** timbres, called **a, b and c** in Buchla's guide. See [below](#the-memory-bank-timbres-a-b-and-c) |

The **TIMBRE** button edits one side at a time. A click advances that side's timbre by one, 0 up to 7 and then back to 0. Holding TIMBRE for about 0.4 s switches between editing the green side and the red side, and the timbre LEDs show which side is being edited. See the [panel reference](02-panel-reference.md#buttons) for the difference from Buchla's guide.

A preset stores the timbre number of each side, not the table. See [Custom transfer tables](08-custom-tables.md).

> [!IMPORTANT]
> **Needs verification:** how the timbre numbers and LEDs on the panel line up with the firmware numbers 0 to 7. The release notes count the non-memory timbres as 1 to 5 in the scan mode and as "timbres 1 to 4" for the stored tables, while Buchla's guide says that in older revisions tables 6, 7 and 8 were not memory bank tables, which implies the panel numbers the timbres 1 to 8 and the memory bank tables as 6, 7 and 8. The firmware's own numbering is 0 to 7, with the memory bank at 5, 6 and 7. This manual keeps the firmware numbering and calls the memory bank a, b and c.

### The fourteen factory tables

The module carries fourteen factory transfer tables in its flash: seven for the green side and seven for the red side. In the Twisted firmware, timbres 1 to 4 on each side use four of the seven; the other three on each side are the tables from the original 259e, which the Twisted firmware does not use. See [Original tables](#original-tables).

## Warp

Warp scales the sine before it addresses the table.

- With the warp knob at zero, the sine still sweeps about **20 percent** of the table. Warp is never fully "off", so the waveshaper always changes the sound a little.
- With the warp knob at maximum and nothing patched, the sine sweeps about **60 percent** of the table.
- The last 40 percent is reachable only through the **warp CV input**. With the warp CV multiplier and the CV both at full, the sine sweeps the whole table.

So the panel range 0 to 10 does cover the whole stored range of the knob, but the knob alone does not take the waveshaper all the way to its extremes. The same holds in Buchla's own 31.2; the community builds do not change it.

## Morph

Morph is a plain linear crossfade with no floor and no curve: at the bottom of the knob you hear only the **red** side, at the top only the **green** side. In a live check the knob's top came out at 4083 of 4095, not at the very top of the range, so allow a hair of headroom. The MORPH CV input and its multiplier add to the knob.

Buchla's guide says a morph voltage pans between the two tables and a warp voltage varies the amplitude of the sinusoidal driving waveform. The firmware agrees. Both can be modulated by the modulation oscillator; see [What it modulates](03-oscillators-and-modulation.md#what-it-modulates).

*New in 31.2C9:* [Timbre scan mode](05-timbre-scan-mode.md) changes what morph does.

## The memory bank timbres a, b and c

Timbres 5, 6 and 7 on either side are not tables. They use the module's **program memory** as if it were a transfer table: the firmware points the table lookup at its own code and reads whatever bytes are there. The result sounds like structured digital noise, with frequent silences.

### The F.M. controls become scan controls

When a side has a memory bank timbre selected, the controls described in the guide as the "mem skew" controls change their job. Instead of being FM depth controls they become **scan controls**, and the FM inputs become table modulators:

- The **start of the scan** in memory is set by the knob. The knob's 4096 steps are spread over the whole 64 KB memory window, so it is a coarse sweep through the program.
- The matching CV input slides that start point in real time.
- Warp sets how wide a stretch of memory is scanned, as with a normal table.

The red side uses the modulation oscillator's F.M. control and input; the green side uses the principal oscillator's F.M. control and input. Selecting a memory bank timbre on the green side also removes the principal F.M. control's effect on pitch.

On some units a pair of LEDs above the F.M. controls lights while this is the case.

> [!NOTE]
> Buchla's 200e User's Guide says the memory bank tables are portions of the operating program and that "this memory is volatile, so it will be different the next time you boot up". The firmware reads them from program flash, which does not change from one boot to the next, so a given firmware version plays the same memory each time. Different firmware versions play different memory, because the program itself is different. This manual describes the firmware.

> [!NOTE]
> The firmware's analysis found that with a memory bank timbre on the red side, the red F.M. knob still affects the **modulation oscillator's pitch** with nothing patched, and the principal's pitch is not affected. This is carried over unchanged from Buchla's firmware, and it is analysis only, not heard on a module. See [Known issues](10-known-issues.md#timbre-scan-mode).

## Original tables

Buchla's guide notes that revision 4 and below were called the **259e Complex Waveform Generator**, whose tables 6, 7 and 8 were not memory bank tables, and that revision 5 and above introduced the memory bank wavetables.

The community firmware can put that original sound back. *New in 31.2C2; remembered since 31.2C3.*

- Power up **holding TIMBRE**, and keep holding it until the module's LEDs come on (about a second), then release. Timbres a, b and c now point at the **six original factory tables**, three per side, instead of memory. The F.M. controls act as FM for a, b and c (as on the original), and the memory scan indication stays off. Timbres 0 to 4 are unchanged.
- Power up **holding SHAPE** the same way to go back to the Twisted behaviour.
- A normal power-up, or one holding both buttons, comes back in whichever mode you chose last. A module that has never been told is in Twisted mode.
- Holding the button at power-up does not also step the timbre or change the waveform.

The choice is stored in a spare byte of the module's calibration area, written without erasing that area, so a power loss during the write cannot cost the presets. *Changed in 31.2C9:* the area holds **752** changes (31.2C3: 1008) because part of it now stores calibration slots; when it is full the last choice stays and further changes are ignored. A firmware update does not clear it.

A preset stores only the timbre number. A preset saved on timbre "a" plays the original table in Original mode and the memory scan in Twisted mode.

The three original tables on each side are assigned to a, b and c in the order they sit in the module's memory, which may not be the order the original panel used. Reports are welcome.

> [!IMPORTANT]
> **Needs verification:** what the timbre LEDs show for a, b and c in Original mode (not recorded), and whether the order of the original tables matches the original 259e panel.

> [!NOTE]
> The Original mode was checked on one module on 2026-10-20, in 31.2C2 and again in 31.2C3. The 31.2C9 build keeps their behaviour.
