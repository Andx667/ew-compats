# Jammer Backpack

A backpack with a jammer. While it is switched on, explosives within 10 m of the wearer cannot be set off with a detonator, and radios near the wearer are jammed. It needs no batteries.

## Using it

1. Wear the **Jammer Backpack** (Arsenal, backpacks).
2. ACE self-interaction, **Equipment > Switch jammer on**. A notification confirms it.
3. To stop, **Equipment > Switch jammer off**.

The jammer also stops when you take the backpack off, drop it or die. Somebody who picks it up has to switch it on again.

## What it does

**Explosives**: an explosive within 10 m of the wearer does not go off when someone uses a detonator on it: the M57 clacker, the M152 transmitter, the dead man's switch, the cellphone, or a detonator of another mod that uses ACE Explosives. It stays armed. It can still be defused, and it can be set off as soon as the jammer is gone.

It does not stop:

- timers
- pressure plates, tripwires and other mines that go off by themselves
- explosives set off by a mission script (`ace_explosives_fnc_scriptedExplosive`)

**Radios**: the wearer is a radio jammer of Crow's Electronic Warfare. Radios within 10 m are jammed fully, and the effect fades out to 25 m. That includes the wearer's own radio and those of their team. Zeus sees it like any other jammer, and the Spectrum Device can find it.

!!! info "Multiplayer only"
    Crow's Electronic Warfare does nothing in singleplayer, so the radio jamming needs a multiplayer session (Eden's *Play in Multiplayer* is enough). The explosives part also works in singleplayer.

## For mission makers

- The state is the public variable `ewc_jammerpack_on` on the unit, for reading only.
- Switching it on and off raises the events `ewc_common_stateChanged` (on every machine) and `ewc_common_jammerChanged` (on the server) with the unit in place of a vehicle, see [Events](events.md).
- Another mod can retexture the backpack with a class that inherits from `ewc_jammerpack_backpack`. It is a jammer too.

## Credits

The backpack is based on [PUBG style jammerpack](https://sketchfab.com/3d-models/pubg-style-jammerpack-58debccc31224042a0e39b83027e553e) by Dooms5555, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). It was reduced in detail, converted for Arma 3 and given a shadow and a collision model.

## Dependencies

- [Crow's Electronic Warfare](https://steamcommunity.com/sharedfiles/filedetails/?id=2515887728)
- [ACE3](https://steamcommunity.com/sharedfiles/filedetails/?id=463939057)
