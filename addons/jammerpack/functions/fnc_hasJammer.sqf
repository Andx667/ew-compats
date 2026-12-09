#include "..\script_component.hpp"
/*
 * Author: Andx
 * Checks if a unit wears a jammer backpack, ewc_jammerpack_backpack or a class that inherits from it.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Wears a jammer backpack <BOOL>
 *
 * Example:
 * [player] call ewc_jammerpack_fnc_hasJammer
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]]];

backpack _unit isKindOf QGVAR(backpack)
