# Selecting stations and playing polyphonically

## Choosing how a tuner selects a slot

A tuner can be controlled in three ways. Whether it uses a control voltage and how depends on the "S&H" and "advance" LEDs.

| "S&H" | "advance" | Behaviour |
|---|---|---|
| off | off | The control voltage is read continuously |
| lit | off | The control voltage is sampled each time a pulse arrives |
| off | lit | Each pulse steps the tuner on to the next slot |

### Continuous control

With both LEDs off and the "slot" LED lit, the tuner's slot number is displayed and follows the control voltage with a sensitivity of 0.5 V per slot. The knob can also change the slot number.

With "frequency" displayed instead, the whole FM band is spread over the 10 V control voltage range. The knob then changes only the frequency of slot 0.

> [!IMPORTANT]
> **Needs verification:** how the knob and the control voltage add together is not stated in the sources, and the 0.5 V per slot figure is from the guide only. Twenty slots at 0.5 V is 10 V, which matches the stated range, but the firmware analysis does not confirm the scaling.

### Sampled control

With "S&H" lit, a pulse arriving at the tuner's pulse input samples the control voltage and the tuner moves to the slot that voltage selects. Use this for stepped, clocked station changes.

### Advance

With "advance" lit, each incoming pulse simply moves the tuner to the next slot.

## Polyphony

The four tuners act as a polyphonic resource: they provide "notes" in turn, each with an attack and decay time. Send pulses at the module and the tuners take successive notes. A red LED shows the status of each tuner.

The "sustain" switch lets a note sustain for as long as the incoming pulse is above the 5 volt threshold. Without it, a note runs its attack and decay.

> [!IMPORTANT]
> **Needs verification:** which jacks carry the pulses and how notes are shared among the four tuners (the order, and what happens when all four are busy) are not described in the guide or the firmware documents available to this manual. Test on a module and record the result.

> [!IMPORTANT]
> **Diagram needed:** a patching example, with a pulse source into the tuners, tuner outputs into a mixer or filter, and the sustain switch.

## Quick knob turns

In 31.0C3 each quick turn of a tuner knob is handled once, when you stop, so the display and LEDs do not freeze while you spin. The radio ends on the frequency shown. *Fixed in 31.0C1.* In Buchla's 31.0b1 a quick spin could freeze the display and LEDs for about two seconds.
