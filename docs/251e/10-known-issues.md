# Known issues

This chapter summarises, for players, what is not fixed or not yet checked in 30.7C6. The full list is in [KNOWN-ISSUES.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/251e/30.7C6/KNOWN-ISSUES.md).

## How much has been tested

30.7C6 is a release candidate.

**Checked on a module** (one module, loaded 2026-12-04): normal play, preset RECALL and SAVE, the sync-next ring on all four sequencers (no freeze), and the Copy/Exchange range check.

**Not yet checked on a module:**

- The short-frame and cut-frame handling, beyond a single truncated frame followed by a correct recall.
- The calibration functions; no calibration record has ever been written to a real module.
- Most of the sequencer fixes from 30.7C3. Of 11 bench checks, two passed on an earlier build with the same sequencer code (the CV knob, and loop nesting). The other nine have not been run: START clearing loop counters, the ghost loop, CV stage-select hysteresis, the three pulse changes, tempo drift, the absolute tempo and SAVE without a pause.

A result on your module that differs from what this manual says is a finding worth reporting.

## Bugs in Buchla's 30.7 that are not fixed

- **An upward Copy that overlaps itself inside the bank** copies the first slots over the later ones before they are read.
- **A well-formed bus frame that is too short for its command** takes the missing argument from an earlier frame.
- **JA mode skips stage 1** when the jump pointer was left at stage 50.
- **RESTORE after a card read error** still reports complete and recalls from a half-restored bank. (Found by reading the code, not by running it.)
- **Sync-next** starts the next sequencer one tick early, and only de-doubles the pulse. It is not aligned to the tick.
- **CV stage select**: the "0 to 45" range in dir mode and the "1 to 46" range in SH mode that some users report are not explained by the firmware; see [CV control](06-cv-control.md).
- **Bus-clock mode**: the 3/4 pulse width is almost zero.
- **Trans pulse**: still at full level only for its first 0.5 ms.
- **BACKUP** misses some pulses, RESTORE timing during card reads, and the "not stored" LED on a preset manager for command 0x03 (by design).
- **The flash-read erratum in SAVE.**
- **The random voltage fill** never fills the 50th stage.

## Behaviour that is unchanged from Buchla's 30.7

- **Fast knob turns** lose steps. Each knob needs about 2 ms of still contacts per step, so a flick faster than about 250 steps per second on clean contacts, or 100 to 150 on worn ones, loses steps. Contact flutter longer than 2 ms can still be read as a step in the wrong direction. These are limits of the knob, not the sequencer.
- **All 21 buttons share one debounce.** Pressing a second button while the first is held can lose the first button's release. A modifier can seem to stay held, and a Remote Enable hold may not be cancelled.
- **Bus waits**: several bus transfers wait with no time limit and the hardware watchdog is off. A stuck bus can freeze the panel until power-cycle. Long operations (SAVE, BACKUP, RESTORE) can drop panel events.
- **Remote Enable tap saves to preset 0** when no preset manager is polling. See [Presets, backup and the bus](07-presets-and-bus.md#remote-enable).
- **A power loss during SAVE** can corrupt presets or make the module reformat its bank.
- **BACKUP in Remote Enable** writes the whole preset bank and can overwrite other modules' areas on the card.
- **The update and your presets**: the update programs the flash page that holds the first byte of the preset bank. Back up before loading.

## Assumptions not measured

- The tempo of 125.00 ms per 1/16 at 120 BPM comes from the firmware model.
- SAVE without a pause assumes the processor's cycle counter runs during a flash write.
- One knob step per click is assumed. If a knob on your unit moves two stages per click, go back to Buchla's 30.7 and report it.

> [!IMPORTANT]
> **Needs verification:** each of the three assumptions above: measure a 1/16 stage at 120 BPM on a scope; listen to a sequence during SAVE; turn each knob one click and check one step.

## Calibration

No calibration record has been written to a real module, and the calibration commands have no protection against a deliberate sender. See [Calibration](08-calibration.md).

## Reporting

Please report: the version after loading (30.7C6); that presets RECALL and SAVE as usual; and, if you can send bus frames, that a valid Copy copies and an out-of-range one changes nothing.
