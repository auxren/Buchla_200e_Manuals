# Antenna and station assignment

## Antenna setup

The antenna plugs into two connectors at the back of the case that holds the 272e: a standard Motorola-type antenna socket and a blue banana jack. Connect the supplied antenna to both. With the system powered, a red LED on the antenna lights to show it is getting power. For the best reception, mount the antenna above the system and keep it clear of large metal objects.

> [!TIP]
> If stations are weak or few, move the antenna before changing any setting. The release notes' bench tests were made with an antenna fitted.

## Slots and stations

The 272e keeps one list of stations that all four tuners share. The guide says the list has 20 slots, and each slot is a station. Slots are numbered; "slot 0" is the one whose frequency can be set by the knob when a tuner is in frequency mode.

## Auto assign

Press "auto assign". The module scans the FM band and assigns the stations with the best signals to the twenty slots. The display reads "scan" until the assignment is complete.

*Version note.* The guide says that from version 30.9 slots are assigned permanently on scanning, whereas in 30.8 a station changed by hand stays saved but is not assigned globally. This firmware is 31.0 based, later than both. The firmware saves the station list to flash when it is stepped, which agrees with permanent assignment.

> [!IMPORTANT]
> **Needs verification:** the firmware evidence does not cover the scan itself, so how stations are ranked, and the time a scan takes, are not documented here.

## Assigning a station by hand

1. On tuner A, select the slot number you want to fill.
2. Dial in the frequency of the station you want to put in that slot.

Tuner A is the master. It is the only tuner that can assign new stations to slots. The other tuners can select the slots but not change them.

## Deleting a station

With the station displayed on tuner A, press "delete". Stations in the slots above the deleted one drop down one slot, so no unfilled slot is left in the middle of the list.

## Seek parameter editing ("SP Edit")

If auto assign does not find enough stations, press and hold "auto assign" to get "SP Edit". Use the pots to raise the thresholds the module uses when seeking.

> [!IMPORTANT]
> **Needs verification:** the guide says only that raising the thresholds helps when auto assign offers too few options; it does not say what each threshold measures, nor which pot is which threshold, and the firmware docs do not cover SP Edit. Confirm on a module before relying on the direction of each pot.

## Frequency limits

Tuning is in 100 kHz steps and is limited to 87.5 to 107.9 MHz. A seek in the firmware has a time limit of about two minutes in 31.0C3, far longer than a normal full-band seek, so a seek that never finishes cannot freeze the module.
