#include "..\script_component.hpp"
/*
 * Author: Andx
 * Detonation handler of ACE, runs on the machine that detonates. Tells the server when a unit uses a detonator.
 * ACE calls it once per explosive, and for a cellphone when it rings and again when it detonates.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Range of the detonator <NUMBER>
 * 2: Explosive <OBJECT>
 * 3: Fuse time <NUMBER>
 * 4: Class name of the detonator, a name with # for timers and scripts <STRING>
 *
 * Return Value:
 * Always true, the detonation is never blocked <BOOL>
 *
 * Example:
 * [player, 5000, _explosive, 0, "ACE_M26_Clacker"] call ewc_explosives_fnc_onDetonate
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]], "", ["_explosive", objNull, [objNull]], "", ["_detonator", "", [""]]];

if (!GVAR(enable) || {isNull _unit}) exitWith {true};

// Every detonator has a trigger type. Timers and scripts are no class, so they have none
private _trigger = getText (configFile >> "CfgWeapons" >> _detonator >> "ace_explosives_triggerType");

if (_trigger != "") then {
    [QGVAR(transmitted), [_unit, _explosive]] call CBA_fnc_serverEvent;
};

true
