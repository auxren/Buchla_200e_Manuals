# Known issues

The full lists are in the release notes for [30.6C4](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/281e/30.6C4/KNOWN-ISSUES.md). This chapter gathers what affects use.

## Not checked on a module

- The power-up refusal pattern (it needs a deliberately damaged load) and a bus hold longer than 3 seconds were checked in the lab only.
- A BACKUP and RESTORE of shaped presets over the bus was checked in the lab only on 30.6C3.
- Quadrature order and pulse outputs with LOG or EXP shapes were checked in the lab only.
- The bus Copy, Exchange, RECALL and SAVE range checks were checked in the lab only and have not been sent to a module.
- The USB Firmware Card route for the community images has not been tried.

> [!IMPORTANT]
> **Needs verification:** each item above on a real module. Reports are welcome, especially from a system whose bus manager does not clear a held bus.

## Behaviour of 30.6C4

- **A message that keeps being refused is dropped.** After 9 tries, or after about a quarter of a second of a busy bus, the module drops the message. A preset manager that misses a reply asks again.
- **An interrupted BACKUP or RESTORE still says done.** If the bus is held during one, the module stops cleanly but still sends the "done" message. Check the result.
- **Pulse outputs stay high about 20 ms longer at power-up** during the self-check.
- **A load that dies right at the start** can leave a processor that neither runs nor shows the refusal pattern. Load that processor again. In a few early stopping points the refusal lights may blink much faster and look dimmer.
- **The loader can still silently drop part of a load.** Always read each processor's version after its load.

## Behaviour of the curve shapes

- Mode buttons act on release. A tap is a press shorter than one second. A button released at the very moment its one-second shape step falls due, while the module is busy with another button, counts as a tap. A tap can also be lost if the module is held up for more than a few milliseconds at that moment, for example by a SAVE.
- The blink of the LOG and EXP lights pauses during a preset save.
- Each light update passes briefly through the other lights, for about 3 microseconds, one to six times a second while a LOG or EXP light blinks. The test module showed no flicker or glow. If you see a faint tick on the other lights, please report it.
- LOG and EXP respond a few microseconds later than LIN. Inaudible.

## Missed notes in sustained mode

In one sustained-mode test run of 30.6C1 on a bus where about 1 % of messages were cut short, 3 of about 1,080 bus notes sent shortly after a cut message gave no envelope. A repeat run had no misses, and neither did the 1,669 notes of the 30.6C4 test. The cause is not known. If you see missed envelopes on a busy bus, report it with the mode the channel was in.

A note or preset change whose own message was cut is still lost.

## Unchanged from Buchla's 30.6

- A RECALL or SAVE makes the module deaf to the bus for a moment, and messages that arrive in it are dropped.
- A mode button held at power-up counts as a press.
- A short quadrature hold (about a third of a second) saves the panel into the current preset until a preset manager has polled the module.
- A link or unlink tap restarts the slower generator of the pair from 0 V.
- Stepping a mode button from sustained mode to the next mode fires one envelope.
- While a pair is linked, a bus note for the second generator holds it high until the first generator reaches the bottom of its cycle.
- The four generators do not give exactly the same time for the same CV (a few percent), and a CV on one stage can lengthen the other stage of the same channel slightly (up to about 3 % on the test module).
- Buttons are read about every millisecond with a 3 ms debounce. In Buchla's firmware a press that landed while another was being handled could be lost; this is fixed in 30.6C1. *Changed in 30.6C1.*

## Release candidate

30.6C4 was tested in part on one module. See the [release notes](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/281e/30.6C4/RELEASE-NOTES.md#test-status).
