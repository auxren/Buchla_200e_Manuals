# Known issues

These apply to 30.1C2 and are mostly unchanged from Buchla's 30.1. Full text: [KNOWN-ISSUES.md](https://github.com/auxren/Buchla_Community_FW_Releases/blob/main/260e/30.1C2/KNOWN-ISSUES.md).

- **Not tested on hardware.** The fixes in 30.1C1 and 30.1C2 are unconfirmed on a module.
- **A long press blocks the panel briefly.** While the module sends the message triggered by the long press, the display and button scanning wait (about one to three and a half milliseconds on a healthy bus). This is Buchla's original behaviour. Only the unlimited wait was removed.
- **Other bus waits are untouched.** The module has no running hardware watchdog, so a different fault could still hang it until a power cycle.
- **Time limits are approximate.** About 0.1 s and about 0.04 s, worked out from the code and not measured.
- **Copy and Exchange check slot numbers only.** A Copy that overlaps its own source inside the bank is still accepted, and a damaged frame that looks like a valid in-range command is still carried out.
- **Card image header.** It still shows version 30.1; the module reports 30.1C2.

## Gaps in this manual

Buchla's guide gives the 260e one page of prose, and the firmware notes cover only the bus and button behaviour. Panel legends, the mode logic and the preset storage are therefore unconfirmed. They are marked in the chapters above.
