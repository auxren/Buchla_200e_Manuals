# Filters and modulation

The 267e has two voltage-controlled filters. This chapter is based on Buchla's guide. The filters are analogue circuits, so the firmware can neither confirm nor contradict their figures; the firmware only reads the panel and sets the control voltages that steer them.

## What each filter does

- With nothing connected to its input, a filter listens to the flat white noise. Patch a signal in and it filters that signal instead.
- **Frequency** sets the centre frequency, from 31 Hz to 4 kHz, and can be voltage controlled.
- **Bandwidth** sets the width of the passband. It varies inversely, from a few octaves wide down to as little as one semitone. It can also be voltage controlled.
- **Modulation.** Apply a signal at **mod in**. A switch chooses any combination of amplitude, frequency and bandwidth modulation. The modulation knob and an applied control voltage together set the depth.

## Patching ideas

These follow from the guide's description rather than being features it names.

- Leave a filter's input unpatched to hear it filter the flat white noise; patch a signal in to filter that instead.
- Patch a random section's output into a frequency or bandwidth control voltage input to give the filter a wandering character.
- Patch a signal to mod in, choose which of amplitude, frequency and bandwidth it modulates with the modulation switch, and raise the modulation knob.

> [!IMPORTANT]
> **Needs verification:** all frequency, bandwidth and modulation figures in this chapter are from the guide only. Checking them needs a measurement on a module.

## What the panel indicators and mode buttons do

The processor reads two mode buttons, each with eight settings, and shows them on indicators on the panel. Their precise meaning is not yet worked out from the firmware. See [Panel reference](02-panel-reference.md#mode-buttons).

> [!NOTE]
> The 30.1C3 beta's start-up LED twinkle deliberately leaves these indicators alone, because they appear to drive the module's modes rather than only light LEDs. See [Firmware and updates](06-firmware-and-updates.md#301c3-unlisted-beta).

## Settings are stored

All knob settings and the two mode settings are stored in presets. See [Presets, backup and the bus](05-presets-and-bus.md).
