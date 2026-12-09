#include "..\script_component.hpp"
/*
 * Author: Andx
 * Stops the radio jammer of an emitter and deletes it. Crow's drops the deleted object from its jammer list itself.
 * SERVER ONLY.
 *
 * Arguments:
 * 0: Emitter <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_emitter] call ewc_jammerpack_fnc_removeEmitter
 *
 * Public: No
 */

params [["_emitter", objNull, [objNull]]];

if (isNull _emitter) exitWith {};

[_emitter, false] call EFUNC(common,setJammer);

deleteVehicle _emitter;
