# Quadrature mode

In quadrature mode the two generators of a pair (A and B, or C and D) work in tandem to make a longer, more complex envelope.

## Linking a pair

Tap the pair's **quadrature button**. The lights near the outputs show that the pair is linked. Tap again to unlink.

> [!NOTE]
> A link or unlink tap restarts the slower generator of the pair from 0 V. This is unchanged from Buchla's firmware.

## The order of events

The trigger logic comes from the first generator (A or C). A pulse on its input starts the sequence:

1. A's attack runs.
2. When A's attack completes, B begins its attack while A stays high.
3. When B's attack completes, A begins its decay while B stays high.
4. When A's decay completes, B begins its decay.

If the first generator is in sustained mode, it stays high until the initiating pulse ends. If it is in cycle mode, the cycle repeats when B's decay ends. *Guide only for the stage order.*

The release notes confirm that quadrature works but record one quirk. While a pair is linked, a bus note for the second generator holds it high until the first generator reaches the bottom of its cycle.

> [!IMPORTANT]
> **Needs verification:** quadrature order and the pulse outputs together with LOG or EXP shapes. These combinations were checked in the lab only. They have not been run on a module.

## Quadrature button at power-up and for the version

The quadrature button has two other jobs.

- **Held while the system powers up**, it loads firmware into that pair's processor. See [Firmware and updates](07-firmware-and-updates.md#a-281e-needs-two-loads).
- **Held for about two seconds** while a preset manager is running on the bus, it makes that processor announce its version. See [Presets, backup and the bus](06-presets-and-bus.md#reading-the-version).
