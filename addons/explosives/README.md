# Explosives

Explosives of ACE that are connected to a detonator are signal sources in the Spectrum Device of Crow's Electronic Warfare. A unit that uses a detonator is one too, for a short time.

## Setting up

Everything is a global setting (CBA addon options, `ewc_explosives_*`), so the server decides.

| Setting | Default | Purpose |
|---|---|---|
| `enable` | on | The feature. Turning it off does not remove signals that are already there. |
| `explosiveRange` | 75 m | Range of the signal of an explosive, 10 to 1000 m. Applied to explosives that are armed afterwards. |
| `detonatorRange` | 1000 m | Range of the signal of a detonator, 50 to 5000 m. Applied the next time one is used. |
| `detonatorDuration` | 8 s | How long the signal of a detonator lasts, 1 to 60 s. |

## How it works

- **Which triggers**: every detonator of ACE, as none needs a wire in the game: the M57 and the M152 only differ in their range, and the cellphone and the dead man's switch are wireless too. Detonators of other mods count as well, by the trigger type in their config (`ace_explosives_triggerType`). Timers, scripts, pressure plates, tripwires and IR sensors have no detonator and give no signal.
- **Explosive**: the machine that connects an explosive to a detonator gets the local event `ace_explosives_clackerAdded` and tells the server, which adds the signal. The event also comes from `ace_explosives_fnc_connectExplosive`, which does nothing for ammo without `ace_explosives_magazine` (the vanilla demolition charge, in ACE 3.21.4).
- **Cellphone**: an explosive placed with a cellphone trigger raises no `clackerAdded`. The server takes it from the event with which ACE shares its phone code, see [Coupling to other mods](#coupling-to-other-mods).
- **End of the signal**: Crow's removes the signals of deleted or dead objects once a second, which covers a detonated explosive. `ace_explosives_defuse` covers one that still exists after it is defused.
- **Detonator**: a detonation handler of ACE runs on the machine that detonates and tells the server. It always returns `true`, so it never blocks a detonation. ACE calls it once per explosive, and for a cellphone when it rings and again when it detonates, so the server only adds a signal to a unit that has none.
- **Why the detonator has no permanent signal**: the detonator is an item, so its signal is on the unit. ACE hands the connected explosives over with the item without an event. Crow's also does not reset the drone jamming state of a player who has any signal (`fnc_jammerServerLoop`), a short signal only delays that.
- **Frequencies**: random, in the band of the experimental antenna (520 to 1090 MHz), away from the radio and drone signals. A detonator is 0.5 MHz above its explosive. The frequency of the explosive is read from the list of Crow's, nothing is stored here. If the explosive has no signal, because it was armed while the setting was off, the frequency of the detonator is random.
- **Init order**: the event handlers are added in preInit, as an init field in the editor can call `connectExplosive`. The signal itself waits until the mission runs, as Crow's adds its handlers in postInit.

The signals have the types `ewc_explosive` and `ewc_detonator`. They only show in the Spectrum Device and cannot be jammed. Only Crow's `radio` type is hidden from its own side by the setting of Crow's, so these are visible to every side.

## Known limits

- ACE checks the range first, and stops at the first handler that blocks a detonation. An attempt that is out of range, or that a handler of another mod blocks before ours, gives no signal.
- The signal of a dead man's switch ends early if its carrier dies, because Crow's removes the signals of dead units.
- A second detonation while a unit still has its signal neither extends it nor changes its frequency.
- Every change of a signal sends the list of all signals to every client (Crow's). Connecting or defusing is one change per explosive, and the explosives that are gone are removed together once a second.

## Functions

| Function | Runs on | Purpose |
|---|---|---|
| `fnc_addSignal` | server | Gives an explosive its signal |
| `fnc_onTransmitted` | server | Gives a unit the short signal of its detonator |
| `fnc_getFrequency` | server | Frequency of a signal of an object, from the list of Crow's |
| `fnc_randomFrequency` | server | Random frequency for an explosive |
| `fnc_onDetonate` | every machine | Detonation handler of ACE |

None of them is public. `ewc_explosives_armed` and `ewc_explosives_transmitted` are internal events to the server.

## Coupling to other mods

- ACE, documented: `ace_explosives_clackerAdded`, `ace_explosives_defuse`, `ace_explosives_fnc_addDetonateHandler` and `ace_explosives_triggerType` in the config of a detonator
- ACE, **internal**: `ace_explosives_broadcastCellphoneInfo` (`[code, [explosive, fuse time]]`). It is a deliberate exception, as ACE has no documented event for a placed cellphone explosive. If ACE renames it or changes its payload, cellphone explosives have no signal and everything else still works. The request for a documented event is in `.github/UPSTREAM_REQUESTS.md`. Test after version bumps of ACE.
- Crow's: `crowsEW_spectrum_addBeacon`, `crowsEW_spectrum_removeBeacon`, `crowsEW_spectrum_beacons`, `crowsEW_spectrum_spectrumDeviceFrequencyRange`

Checked against ACE 3.21.4 and Crow's Electronic Warfare 2.8.0.

## Dependencies

- [Crow's Electronic Warfare](https://github.com/Crowdedlight/Crows-Electronic-Warfare) (`crowsEW_spectrum`)
- [ACE3](https://github.com/acemod/ACE3) (`ace_explosives`)

## Maintainer

- Andx
