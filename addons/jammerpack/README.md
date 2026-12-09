# Jammer Backpack

A backpack, `ewc_jammerpack_backpack`, that is a jammer while its wearer has switched it on with ACE self-interaction. Explosives within 10 m of the wearer cannot be set off with a detonator, and the wearer is a radio jammer of Crow's Electronic Warfare with a full radius of 10 m. It needs no batteries and runs until it is switched off, the backpack is taken off or the wearer dies.

## How it works

- **State**: the public variable `ewc_jammerpack_on` on the unit, not on the backpack, so a dropped backpack is always off and the next wearer starts with it off. Only the server sets it (`fnc_handleToggle`, on the server event `ewc_jammerpack_toggle`). Switching on needs a living unit that wears the backpack (`fnc_hasJammer`: `ewc_jammerpack_backpack` or a class that inherits from it).
- **Switch**: `fnc_addActions` adds *Equipment > Switch jammer on* and *Switch jammer off* to the ACE self-actions of `CAManBase`. They only show while the player wears the backpack, one at a time.
- **Explosives**: `fnc_handleDetonation` is a detonation handler of ACE Explosives (`ace_explosives_fnc_addDetonateHandler`), added on every machine because ACE asks the handlers on the machine of the unit that triggers. It blocks the detonation when the trigger item is a detonator (`ace_explosives_detonator = 1` in its config, cached per class) and a unit within `JAMMER_RADIUS` of the explosive has the jammer on and wears the backpack. The explosive stays where it is and armed: it can be set off as soon as the jammer is gone, and it can be defused.
    - Blocked: `ACE_Clacker`, `ACE_M26_Clacker`, `ACE_DeadManSwitch`, `ACE_Cellphone` and detonators of other mods.
    - Not blocked: timers (`#timer`), `ace_explosives_fnc_scriptedExplosive` (`#scripted`), the explosion on a failed defuse (`#ExplodeOnDefuse`). Pressure plates, tripwires and other engine-triggered mines never reach the handlers.
    - Explosives are not frozen like the DUKE does (`enableSimulationGlobal false`), and no `ewc_common_iedJammed` is raised.
- **Radios**: `ewc_common_fnc_setJammer` with the unit as the jammer object and `JAMMER_RADIUS` as the full radius, so the falloff is the default 1.5 radii (out to 25 m). The first switch on registers it with Crow's. Crow's measures from where the unit is, so the jammer moves with it, and drops it when the unit dies. Crow's jams everyone in range, the wearer too.
- **Taking the backpack off**: the radio jammer sits on the unit, so it would go on without the backpack. Clients watch their own loadout (CBA player event `loadout`) and send the switch off when the backpack is gone. The detonation check looks at the backpack itself, so it is right even before that arrives.
- **Notification**: `ewc_common_fnc_notifyState` with the unit, so the wearer gets the same CBA notification as the crew of a jammer vehicle. A wearer inside a vehicle gets none, `fnc_onStateChanged` only tells the occupants of the object.

## Functions

| Function | Runs on | Purpose |
|---|---|---|
| `fnc_addActions` | clients | The switch on and off actions |
| `fnc_hasJammer` | all | Does the unit wear a jammer backpack |
| `fnc_handleToggle` | server | Switches the jammer of a unit, sets the variable and the Crow's jammer |
| `fnc_handleDetonation` | all | Detonation handler of ACE Explosives |

## Known limits

- A unit that switched the jammer on and then becomes AI (the player disconnects and the unit stays) keeps jamming radios: only player clients watch their loadout. The explosives check is not affected.
- The radius is fixed (`JAMMER_RADIUS` in `script_component.hpp`), there is no setting.

## Model

`data/` holds the model, its textures and rvmat, licensed CC BY 4.0 (see `data/LICENSE`): based on [PUBG style jammerpack](https://sketchfab.com/3d-models/pubg-style-jammerpack-58debccc31224042a0e39b83027e553e) by Dooms5555. `data/ui/` holds the inventory icon, a render of the model (see `data/ui/LICENSE`).

- Made in Blender with [Arma 3 Object Builder](https://github.com/MrClock8163/Arma3ObjectBuilder): placed in character space (origin at the feet, the pack from 1.07 to 1.81 m, the frame against the back at y = 0.15, the pack towards +Y and the shoulder loops towards -Y: the backpack proxy puts +Y behind the character), `autocenter = 0`
- LODs: Resolution 1, 2, 4, 8 (8000, 4000, 1600, 600 triangles, decimated from the 318k of the source), Shadow Volume 0 (voxel remesh, closed, the shoulder loops left out), Geometry (one box around the pack, 10 kg)
- Textures 2048² converted with ImageToPAA: `_co` (the source texture), `_nohq` (baked from the source mesh, green channel inverted), `_smdi` (derived from the brightness of `_co`, the source has no specular map). Super shader rvmat
- The source `.blend` and PNGs are not in the repository

## Dependencies

- [Crow's Electronic Warfare](https://github.com/Crowdedlight/Crows-Electronic-Warfare) (`crowsEW_main`, through `ewc_common_fnc_setJammer`)
- [ACE3](https://github.com/acemod/ACE3) (`ace_interact_menu`, `ace_explosives`): `ace_interact_menu_fnc_createAction`, `addActionToClass`, `ace_explosives_fnc_addDetonateHandler`, the config entry `ace_explosives_detonator`

## Maintainer

- Andx
