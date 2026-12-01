#include "..\script_component.hpp"
/*
 * Author: Andx
 * Returns the frequency of a Spectrum signal of an object, read from the list of Crows instead of tracked here.
 *
 * Arguments:
 * 0: Object <OBJECT>
 * 1: Type of the signal <STRING>
 *
 * Return Value:
 * Frequency in MHz, -1 if the object has no such signal <NUMBER>
 *
 * Example:
 * [_explosive, "ewc_explosive"] call ewc_explosives_fnc_getFrequency
 *
 * Public: No
 */

params [["_object", objNull, [objNull]], ["_type", "", [""]]];

// Layout of Crows: [object, frequency, range, type]
private _beacons = missionNamespace getVariable [CROWS_VAR_BEACONS, []];
private _index = _beacons findIf {(_x select 0) isEqualTo _object && {(_x select 3) == _type}};

if (_index == -1) exitWith {-1};

(_beacons select _index) select 1
