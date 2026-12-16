# Euclidean rhythms and randomize

> [!NOTE]
> This chapter is based on Buchla's 200e User's Guide. The firmware evidence for the 252e does not cover the pattern generator, so this chapter rests on the guide alone.

## Euclidean rhythms

A Euclidean rhythm spreads a number of pulses as evenly as possible across a number of beats. Using the greatest common divisor of the two numbers, it produces many of the common rhythms of world music. The 252e uses it as a rhythm library for a ring.

> [!WARNING]
> **Euclidean mode is destructive.** Any pulse data in the selected ring is erased and replaced by the Euclidean pattern. Copy or save what you want to keep first, and consider storing a preset before you start.

### To generate a pattern

1. Turn **beats/cycl** to select the ring.
2. Press **RHYTHM SELECT** to choose "Euclidean".
3. Turn **pattern #** to step through the patterns available for that number of beats. The segmented display to the left of the encoder shows how many pulses the current pattern has.
4. The pattern is drawn in red pulses. To add the pattern in green or blue instead, hold the **green** or **blue** button while selecting the pattern number.

### To leave Euclidean mode

Press **RHYTHM SELECT** again, or turn **beats/cycl** to select a different ring.

Other parameters cannot be edited while Euclidean mode is active. To avoid confusion, the module returns to the user-defined edit mode when you leave.

> [!IMPORTANT]
> **Needs verification:** whether the generated pattern replaces only the pulses of the colour you chose or every colour in the ring. The guide says "any pulse data in the selected ring" is erased, and that the colours added to the pattern are chosen by holding green or blue.

## Randomize

In the pulses layer, hold **blue** and press **edit**. The selected ring is filled with a random pattern of blue pulses. The same technique also works on CV values and on cell subdivide pulses, using the layer that is shown.

> [!IMPORTANT]
> **Needs verification:** whether randomize erases the data already in the ring or adds to it, and how random CV values are limited in range. The guide does not say. Store a preset before trying it.
