# Presets, Remote Enable and the bus

## Presets

Patch routings and level settings are stored in the module and recalled by a 225e or 206e preset manager. Like every 200e module, the 210e keeps its own settings in its own memory. A preset holds the module's routings and levels, and recalling it restores them. A system can hold up to 30 presets, each recalled by sending its number to all the modules at once. The 210e firmware reserves room for 30 presets of 80 bytes each.

The preset manager is described in Buchla's guide in the chapter on the 225e and 206e; this section covers only what is specific to the 210e.

### What a recall does to the knobs

The 210e's level controls are rotary encoders, so after a recall the knob position means nothing: the LEDs show the true level, and you simply turn the encoder to change it. The guide's "knob catcher" description for potentiometers does not apply to rotary encoders.

> [!IMPORTANT]
> **Needs verification:** the guide describes the knob catcher in general terms for modules with real potentiometers. The 210e has encoders, so there is probably nothing to catch up, but the sources do not say so for this module.

## Remote Enable

The **Remote** switch connects or disconnects the module from the central library. The lit LED means it is connected.

With Remote on, the module takes part in global presets: it stores and recalls with the other modules, and accepts the preset commands from the bus (RECALL, SAVE, Copy, Exchange, card BACKUP and RESTORE). With Remote off, the module is left out, which is useful when you want to vary one preset on the other modules without changing the 210e.

A sustained press on the Remote switch displays the module's software version on the preset manager's screen. The 210e reports **30.5AC3** in this announcement on the bus.

> [!IMPORTANT]
> **Needs verification:** what a short tap of the Remote switch does on the 210e (for example whether it can save to preset slot 0 when no preset manager has polled the module, as on the 251e) is not documented for this module. Treat a tap as the connect/disconnect toggle the guide describes.

## Module ID

The 210e does not have a module ID that the sources describe. Where a system has several copies of a module, a module ID tells them apart on the bus; the guide mentions DIP switches on the back of such modules.

## Backup and restore

The preset manager can back up all modules' parameters and presets to a memory card and restore them. The guide recommends it before reprogramming a module and in case a module is lost or damaged. See the preset manager chapter of Buchla's guide for the procedure.

> [!WARNING]
> Take a backup of your presets before flashing new firmware.

## Copy and Exchange safety notice

> [!WARNING]
> **Notice (2026-12-04): bus Copy/Exchange commands can damage flash.** The 200e bus preset commands Copy (0x07) and Exchange (0x08) carry slot numbers that Buchla's firmware never range-checks. A corrupted bus frame, for example one cut short by bus noise or a misbehaving device, can be read as one of these commands by every module that has Remote enabled. On a 210e running Buchla's 30.5A or 30.5AC1 it can write over memory outside the preset bank, including the bank's own markers (which can make the module reformat the whole bank at the next power-up), or loop for ever rewriting flash. 30.5AC3 range-checks the slot numbers.

In 30.5AC3 a Copy or Exchange is carried out only if the last slot is 29 or less, the first slot is not after the last, and the destination range ends at slot 29 or before. Anything else is ignored: nothing is written and the module carries on. Copy and Exchange inside the bank behave as before. *New in 30.5AC3.*

> [!NOTE]
> Only the slot numbers are checked. A Copy whose destination overlaps its source inside the bank is still accepted. A damaged frame that still looks like a valid in-range command is still carried out. Turning Remote off when you are not using bus preset functions is the safest setting.

> [!IMPORTANT]
> **Needs verification:** the range check has been run only in an emulator, not on a module. If you try it, send one Copy inside the bank (for example slot 0 to slot 1), which should copy, and one out of range (for example first 0, last 0, destination 30), which should change nothing.
