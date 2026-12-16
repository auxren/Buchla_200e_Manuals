# 267e Dual Random Voltage Generator

The Buchla 267e, titled "Source of Uncertainty with Filters" in Buchla's guide, combines a noise source, two fluctuating random voltage sections (A and B) and two voltage-controlled filters. Each random section produces a smoothly wandering voltage whose speed is controllable, and can be sampled by an incoming pulse, with an external control voltage that can be passed through, randomised, or anything in between. This manual covers the module running the community firmware 30.1C2, which is Buchla's 30.1 with fixes. It explains what each part does, how the random sections and filters behave, how presets and Remote Enable work, and how to update the firmware.

Applies to firmware **30.1C2**.

> [!WARNING]
> **Loading any community firmware erases the module's 30 presets.** Take a BACKUP first. **Do not install on a module that reports version 30.2.** Some 267e modules carry a 30.2 firmware that Buchla has not published; the community builds are based on 30.1, replace it, and there is no way back to 30.2. Read the version your module announces before you load anything. See [Firmware and updates](06-firmware-and-updates.md#check-your-version-first).

> [!NOTE]
> This manual draws on Buchla's 200e User's Guide v1.4 (a one-page description of the 267e plus the common preset, Remote Enable and firmware-update pages), checked against the firmware analysis notes and the community release notes. It is not a Buchla publication. The guide has no panel diagram or control-by-control list for this module, and much of the module is analogue circuitry the firmware cannot confirm, so many statements are marked as coming from the guide only. Where Buchla's guide and the firmware differ, a note says so and this manual describes the firmware.

## Contents

1. [Overview](01-overview.md)
2. [Panel reference](02-panel-reference.md)
3. [Random voltages](03-random-voltages.md)
4. [Filters and modulation](04-filters-and-modulation.md)
5. [Presets, backup and the bus](05-presets-and-bus.md)
6. [Firmware and updates](06-firmware-and-updates.md)
7. [Known issues](07-known-issues.md)
