# Overview

## What the 272e does

The 272e contains four FM tuners, called A, B, C and D, that share one data base of stations. The data base has 20 "slots", and each slot is assigned to an FM station. A tuner is always set to one slot, or, in free-tuning mode, to a frequency of your choosing. You choose the slot with the panel knob or with a control voltage, either continuous or sampled by a pulse. Tuner A is the master: it is the only tuner that can assign a new station to a slot.

The module also has a polyphonic resource. The four tuners provide "notes" in turn, with variable attack and decay times, and a sustain switch can hold a note for as long as the incoming pulse stays above a 5 volt threshold. A red LED shows the status of each tuner.

> [!NOTE]
> The guide says there are 20 slots. The firmware keeps a table of 21 entries for the station list, and does not say how the extra entry is used. It may be the free-tuning frequency (the guide calls this "slot 0"). See [Known issues](07-known-issues.md#slot-count).

## What you need

- A working antenna fitted to the back of the instrument. See [Antenna and station assignment](03-stations-and-slots.md#antenna-setup).
- Stations that can be received where you are. The 272e tunes the FM band only, 87.5 to 107.9 MHz in 100 kHz steps.
- Optionally a preset manager (225e or 206e) for presets, and pulse and CV sources to select slots.

## How this manual is organised

| Chapter | What it covers |
|---|---|
| [Panel reference](02-panel-reference.md) | The controls, displays and LEDs |
| [Antenna and station assignment](03-stations-and-slots.md) | Connecting the antenna, auto assign, manual assignment, deleting, seek parameters |
| [Selecting stations and playing polyphonically](04-selecting-and-polyphony.md) | Slot selection by knob, CV, S&H and advance; attack, decay and sustain |
| [Presets, backup and the bus](05-presets-and-bus.md) | Remote Enable, SAVE and RECALL, the bus rules this firmware has |
| [Firmware and updates](06-firmware-and-updates.md) | Versions, what the community build fixes, how to install |
| [Known issues](07-known-issues.md) | Behaviour to know about |

## Community firmware in one paragraph

The community build 31.0C3 changes no panel function and no preset format. It removes ways the module could freeze (after quick knob turns, on a slow or stuck bus, on a stray key code), keeps listening after a collision on the bus, and ignores out-of-range preset Copy and Exchange commands. See [Firmware and updates](06-firmware-and-updates.md).
