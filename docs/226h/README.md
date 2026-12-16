# 226h CV-to-MIDI Interface

The 226h is an h-series module of the Buchla 200e system. From the firmware it reads six pitch control voltages and six gate inputs, and sends them as MIDI note messages onto the 200e internal buses (the firmware analysis notes call it a CV to MIDI interface). It has two buttons, a rotary encoder and ten LEDs, stores its settings in the 30-slot preset bank like the other 200e modules, and has a gain calibration for its six CV inputs. This manual covers the community firmware 30.1C2, which is Buchla's 30.1 with an encoder fix and a safety check on the bus Copy and Exchange commands.

Applies to firmware **30.1C2**.

> [!NOTE]
> Buchla's 200e User's Guide v1.4 has no section for the 226h. This manual uses the guide only for the preset manager, Remote Enable and firmware-update material common to every module, and for its few mentions of the 226h as a source of bus note messages. Everything about the module itself comes from the community release notes and the firmware analysis notes, so it is thinner than the manuals for modules the guide covers, and many panel details are marked **Needs verification**. It is not a Buchla publication.

## Contents

1. [Overview](01-overview.md)
2. [Panel reference](02-panel-reference.md)
3. [CV inputs, notes and calibration](03-cv-notes-and-calibration.md)
4. [Presets, backup and the bus](04-presets-and-bus.md)
5. [Firmware and updates](05-firmware-and-updates.md)
6. [Known issues](06-known-issues.md)
