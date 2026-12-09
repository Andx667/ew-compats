# Jammer Backpack

A backpack, `ewc_jammerpack_backpack`, that is a jammer while it is switched on with ACE self-interaction. Explosives within 10 m of the backpack cannot be set off with a detonator, and it is a radio jammer of Crow's Electronic Warfare with a full radius of 10 m. The state belongs to the backpack: it keeps jamming when it is dropped, stored in a vehicle or left on a corpse, and whoever wears it next can switch it off. It needs no batteries.

## How it works

- **State**: the public variable `ewc_jammerpack_on` on the backpack (`backpackContainer`), which stays with it when it is dropped, stored or picked up by someone else. Only the server sets it (`fnc_handleToggle`, on the server event `ewc_jammerpack_toggle`). Switching needs a living unit that wears the backpack (`fnc_hasJammer`: `ewc_jammerpack_backpack` or a class that inherits from it).
- **Emitter**: the backpack is a proxy, not an object in the world, so it can't be the jammer of Crow's (Crow's measures the distance to the jammer and drops jammers that are not alive). Switching on creates an emitter, `ewc_jammerpack_emitter`: an invisible `Helper_Base_F` like ACE's dummies (a helipad would draw AI helicopters), never destroyed. It is registered once as the radio jammer and attached to whatever holds the backpack. Switching off, or the backpack being deleted, removes it (`fnc_removeEmitter`).
- **Following the backpack**: `fnc_updateEmitters`, a per-frame handler on the server every `EMITTER_INTERVAL` (1 s), runs only while a backpack is on and removes itself after. It attaches each emitter to `objectParent` of its backpack: the weapon holder of a dropped backpack, the vehicle it is stored in, the dead unit that wears it. The wiki does not say what that is for a living wearer, so when it is null the wearer is searched in `allUnits`. Re-attaching does not touch Crow's, the jammer stays registered.
- **Switch**: `fnc_addActions` adds *Equipment > Switch jammer on* and *Switch jammer off* to the ACE self-actions of `CAManBase`. They only show while the player wears the backpack, one at a time, by the state of the backpack.
- **Explosives**: `fnc_handleDetonation` is a detonation handler of ACE Explosives (`ace_explosives_fnc_addDetonateHandler`), added on every machine because ACE asks the handlers on the machine of the unit that triggers. It blocks the detonation when the trigger item is a detonator (`ace_explosives_detonator = 1` in its config, cached per class) and an emitter is within `JAMMER_RADIUS` of the explosive. Every machine keeps its own list of the emitters (`ewc_jammerpack_emitters`, filled by the XEH init of the class, which also runs for joining players), so the check needs no network traffic. The explosive stays where it is and armed: it can be set off as soon as the jammer is gone, and it can be defused.
    - Blocked: `ACE_Clacker`, `ACE_M26_Clacker`, `ACE_DeadManSwitch`, `ACE_Cellphone` and detonators of other mods.
    - Not blocked: timers (`#timer`), `ace_explosives_fnc_scriptedExplosive` (`#scripted`), the explosion on a failed defuse (`#ExplodeOnDefuse`). Pressure plates, tripwires and other engine-triggered mines never reach the handlers.
    - Explosives are not frozen like the DUKE does (`enableSimulationGlobal false`), and no `ewc_common_iedJammed` is raised.
- **Radios**: `ewc_common_fnc_setJammer` with the emitter and `JAMMER_RADIUS` as the full radius, so the falloff is the default 1.5 radii (out to 25 m). Crow's jams everyone in range, the wearer too.
- **Notification**: `ewc_common_fnc_notifyState` with the unit that switched, so it gets the same CBA notification as the crew of a jammer vehicle. A unit inside a vehicle gets none, `fnc_onStateChanged` only tells the occupants of the object.

## Functions

| Function | Runs on | Purpose |
|---|---|---|
| `fnc_addActions` | clients | The switch on and off actions |
| `fnc_hasJammer` | all | Does the unit wear a jammer backpack |
| `fnc_handleToggle` | server | Switches the backpack a unit wears, creates or removes its emitter |
| `fnc_updateEmitters` | server | Per-frame handler that keeps the emitters on whatever holds their backpack |
| `fnc_removeEmitter` | server | Stops the radio jammer of an emitter and deletes it |
| `fnc_handleDetonation` | all | Detonation handler of ACE Explosives |

## Known limits

- An emitter follows its backpack up to `EMITTER_INTERVAL` (1 s) late when the backpack changes hands.
- A backpack that is stored inside another container (a crate) jams from that container, like one in a vehicle.
- The radius is fixed (`JAMMER_RADIUS` in `script_component.hpp`), there is no setting.

## Model

`data/` holds the model, its textures and rvmat, licensed CC BY 4.0 (see `data/LICENSE`): based on [PUBG style jammerpack](https://sketchfab.com/3d-models/pubg-style-jammerpack-58debccc31224042a0e39b83027e553e) by Dooms5555. `data/ui/` holds the inventory icon, a render of the model (see `data/ui/LICENSE`).

- Made in Blender with [Arma 3 Object Builder](https://github.com/MrClock8163/Arma3ObjectBuilder): placed like the base game's rigged backpacks (bottom of the pack 5 cm above the origin, top at 0.79 m: a rigged backpack is not in character space, the skeleton lifts it to the back; the frame against the back at y = 0.15, the pack towards +Y and the shoulder loops towards -Y: the backpack proxy puts +Y behind the character), `autocenter = 0`
- LODs: Resolution 1, 2, 4, 8 (8000, 4000, 1600, 600 triangles, decimated from the 318k of the source), Shadow Volume 0 (voxel remesh, closed, the shoulder loops left out), Geometry (one box around the pack, 10 kg), Land Contact (four points under the bottom of the pack, so a dropped backpack stands upright; points on the outer face let the engine lay it the wrong way round, sunk into the ground; without it the engine placed the dropped backpack by its origin, a metre above the ground)
- Rigged like the backpacks of the base game: every LOD is weighted to the bone `spine3`, and `data/model.cfg` gives the model the character skeleton `OFP2_ManSkeleton` (Bohemia Interactive's bone list, which has to be repeated as it is), so the backpack moves with the body when crouching or prone. The skeleton only takes effect in a binarized model: built without Arma 3 Tools the backpack stays in the standing pose
- Textures 2048² converted with ImageToPAA: `_co` (the source texture), `_nohq` (baked from the source mesh, green channel inverted), `_smdi` (derived from the brightness of `_co`, the source has no specular map). Super shader rvmat
- The source `.blend` and PNGs are not in the repository

## Dependencies

- [Crow's Electronic Warfare](https://github.com/Crowdedlight/Crows-Electronic-Warfare) (`crowsEW_main`, through `ewc_common_fnc_setJammer`)
- [ACE3](https://github.com/acemod/ACE3) (`ace_interact_menu`, `ace_explosives`): `ace_interact_menu_fnc_createAction`, `addActionToClass`, `ace_explosives_fnc_addDetonateHandler`, the config entry `ace_explosives_detonator`

## Maintainer

- Andx
