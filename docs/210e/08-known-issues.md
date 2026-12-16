# Known issues

These are the issues listed in the [30.5AC3 known issues](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/210e/30.5AC3/KNOWN-ISSUES.md). Several are Buchla's original behaviour, unchanged.

## Buttons: two presses close together

A second button pressed within about 11 ms of the first can erase the first press, and two button events inside the same pass of the main program can overwrite each other. This is Buchla's original behaviour.

## Bus waits have no time limit

Some waits on the bus have no time limit, as in Buchla's 30.5A. A fault on the bus can still hang the module until a power cycle.

## Display must be watched

The display is redrawn from the main program instead of while the module is listening to its encoders. This has not yet been seen on a module. The displays should never glitch while an encoder is turned quickly during bus traffic; a glitch would be worth reporting.

## Encoders at their limits

Chatter or overshoot at a limit can still shift the encoder's count by one transition. After that, chatter at rest on the side away from the limit can flash one step and come straight back. The final value is correct. The top of the control voltage range is uneven, as in Buchla's firmware. This was checked in an emulator only.

## Copy and Exchange range check

Only the slot numbers are checked. See [Presets, Remote Enable and the bus](06-presets-and-bus.md#copy-and-exchange-safety-notice).

## LED flicker on encoder turns

A tester using 30.5AC1 reported that every LED flickers on each encoder turn. The same flicker appeared with Buchla's stock 30.5A. Its cause was not found in the firmware investigation, and 30.5AC3 does not claim to fix it.

## Release candidate

30.5AC3 is emulator-verified and independently reviewed but not yet run on a module. Timing figures quoted for 30.5A (a few milliseconds of deafness to the encoders in each update cycle) are calculated from the code, not measured.
