#include "..\script_component.hpp"
/*
 * Author: Andx
 * Switches the jammer of a unit on or off: the public variable ewc_jammerpack_on, which fnc_handleDetonation reads,
 * and a radio jammer of Crow's on the unit. Switching on needs a living unit that wears the backpack.
 * SERVER ONLY, on the event ewc_jammerpack_toggle.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Switch on <BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, true] call ewc_jammerpack_fnc_handleToggle
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]], ["_on", false, [false]]];

if (isNull _unit) exitWith {};

if (_on && {!alive _unit || {!([_unit] call FUNC(hasJammer))}}) exitWith {};

// The loadout event of a client can come several times before the variable arrives there
if ((_unit getVariable [QGVAR(on), false]) isEqualTo _on) exitWith {};

_unit setVariable [QGVAR(on), _on, true];

[_unit, _on, JAMMER_RADIUS] call EFUNC(common,setJammer);

[_unit, getText (configFile >> "CfgVehicles" >> QGVAR(backpack) >> "displayName"), _on] call EFUNC(common,notifyState);
