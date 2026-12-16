# Known issues

This chapter summarises, for players, what is not fixed or not yet checked in 30.2C2. The full list is in [KNOWN-ISSUES.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/257e/30.2C2/KNOWN-ISSUES.md).

## How much has been tested

30.2C2 is a release candidate.

**Checked on a module:** nothing for 30.2C2. Its predecessor 30.2C1 was loaded on one module on 2026-11-19; the load worked and the module reported 30.2C1. None of the fixes has been checked on hardware.

**Checked in an emulator and by independent review:** the Copy/Exchange range check, with every combination of out-of-range slot numbers ignored and in-bank commands writing the same data as 30.2C1.

A result on your module that differs from what this manual says is a finding worth reporting.

## Installing erases the presets

The update contains an empty preset bank, as Buchla's does. Take a BACKUP first if the presets matter.

## Bugs in Buchla's 30.2 that are not fixed

- **A freeze after a bus SAVE** has been seen once on a module running Buchla's 30.2, after a SAVE sent to all modules. The cause is not established. The likeliest candidate is the unlimited bus waits below.
- **Waits on the bus.** Some bus transfers wait with no time limit and the hardware watchdog is off. A stuck bus can freeze the module until power-cycle.
- **Dropped events.** The module queues one event every millisecond and handles one per pass of its main program, so a stall of about 30 ms makes it drop events silently.
- **Buttons share one debounce.** A second button pressed within about a tenth of a second of the first can be ignored. This matters most when you press two panel buttons quickly.
- **Pots at power-up.** The module starts from its first preset, not from the panel; a knob takes effect once it has been turned.
- **Remote Enable with no preset manager.** A tap stores the settings into preset slot 0, and the module announces its version on a hold only after a preset manager has polled.
- **No CV calibration.** The module has no calibration routine; it applies a fixed small offset to its inputs.
- **Copy/Exchange range check.** Only the slot numbers are checked; see [Presets](05-presets-and-bus.md#copy-and-exchange-safety-notice).

## Card image header

The firmware-card image header still reads 30.2. This is cosmetic. The module reports 30.2C2.

## Open points in this manual

- Which sections share slew knobs, and whether each pair has its own Rate / Time switch. See [Panel reference](02-panel-reference.md).
- The hold time for auto-pulse, and how Rate or Time is shown. See [Sections C to H](04-slew-and-auto-pulse.md).
- The breakpoint response and the smallest input step that reaches the output. See [Sections A and B](03-transfer-function.md).
- Module ID switches. See [Presets](05-presets-and-bus.md#module-id-and-the-bus-address).
