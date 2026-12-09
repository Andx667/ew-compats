#include "..\script_component.hpp"
/*
 * Author: Andx
 * Detonation handler of ACE Explosives: blocks the detonation of an explosive within JAMMER_RADIUS of a switched on
 * jammer backpack (its emitter, wherever the backpack is: worn, dropped, on a corpse or in a vehicle), when it is set
 * off with a detonator (the clacker, the cellphone, the dead man's switch or any item with
 * ace_explosives_detonator = 1). Timers, scripted detonations and explosions on a failed defuse go through the same
 * handlers without a detonator item, so they are not blocked. Pressure plates and tripwires do not reach the handlers
 * at all.
 * Runs on the machine of the unit that triggers, added on every machine in postInit.
 *
 * Arguments:
 * 0: Unit that triggers <OBJECT>
 * 1: Max range <NUMBER>
 * 2: Explosive <OBJECT>
 * 3: Fuse time <NUMBER>
 * 4: Trigger item class <STRING>
 *
 * Return Value:
 * Detonation allowed <BOOL>
 *
 * Example:
 * [player, 250, _explosive, 0, "ACE_Clacker"] call ewc_jammerpack_fnc_handleDetonation
 *
 * Public: No
 */

params ["", "", ["_explosive", objNull, [objNull]], "", ["_triggerItem", "", [""]]];

private _isDetonator = GVAR(detonators) getOrDefaultCall [_triggerItem, {
    getNumber (configFile >> "CfgWeapons" >> _triggerItem >> "ace_explosives_detonator") == 1
}, true];

if (!_isDetonator || {isNull _explosive}) exitWith {true};

GVAR(emitters) = GVAR(emitters) - [objNull];

GVAR(emitters) findIf {_x distance _explosive <= JAMMER_RADIUS} == -1
