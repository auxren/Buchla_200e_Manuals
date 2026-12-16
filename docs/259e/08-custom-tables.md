# Custom transfer tables

*New in 31.2C9.* The module can play your own transfer tables in place of the factory ones. Sending tables and choosing which one plays are done by a program on the bus; nothing on the panel does it, and **with no table command sent, nothing changes**.

> [!NOTE]
> Custom tables are not in Buchla's firmware or guide. This chapter is written from the community release notes, which describe the feature at a high level. The firmware analysis notes available for this manual do not cover it, so details such as the exact commands are not given here.

> [!IMPORTANT]
> **Needs verification:** the custom-table commands were checked in an emulator only. They have not been run on a module. Treat this chapter as a description of what the build is meant to do.

## What a custom table is

A transfer table is the curve the sine scans (see [How the waveshaper works](04-timbres-and-waveshaping.md#how-the-waveshaper-works)). A custom table has the same format as a factory one: **2048 entries**, each a signed 16-bit number. The module has **two user table slots**. A program sends a table over the bus into the module's memory, the module checks it with a CRC, and then writes it to flash, where it stays until it is replaced.

## The map

The module keeps a **map** that decides which table each timbre plays. It covers timbres 1 to 4 on each side, green and red, and lets each of them play:

- any of the **fourteen factory tables**, including the six original-259e tables that the Twisted firmware leaves unused, or
- one of the **two user tables**.

Timbre 0, the memory bank timbres a, b and c, the Twisted or Original choice, warp, morph, presets and the calibration are not changed by the map.

## Trying a map and keeping it

- Changing the map takes effect **at once** and costs no flash write.
- **SAVE** makes the current map the power-up state. The map is kept in a journal of 32 records, and one page erase is needed only when that journal fills up.
- **RESET** returns the map to the factory tables.

Committing a table to flash stalls the module's main loop for roughly a quarter of a second. The sending program has to pace table uploads, because the module's receive memory is 256 bytes.

## Presets and custom tables

A preset stores **timbre numbers, not tables**. A preset plays whatever table the current map assigns to its timbre numbers. If you change the map, existing presets sound different.

> [!WARNING]
> If you share presets, share the map as well. A preset restored onto a module with a different map plays different tables.

In [timbre scan mode](05-timbre-scan-mode.md), a user table placed on a scan position is passed through as the scan moves.

## Safety

The addresses the module erases and writes during table commands are constants in its code, so no bus byte can choose an address. In the emulator test, the preset bank, the calibration page and the journals were filled with random data and were byte-identical after every frame and boot. A power loss during a table write was not tested.

Going back to an earlier firmware leaves the tables and the map in flash, where earlier builds ignore them.
