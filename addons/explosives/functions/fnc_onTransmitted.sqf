#include "..\script_component.hpp"
/*
 * Author: Andx
 * Gives a unit that uses a detonator a Spectrum signal for a short time, next to the frequency of the explosive. A unit
 * has only one at a time, so several explosives that are detonated at once give one signal, next to the first of them.
 * The signal has to end: Crows does not reset the drone jamming of a player who has any signal.
 * SERVER ONLY.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Explosive <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, _explosive] call ewc_explosives_fnc_onTransmitted
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]], ["_explosive", objNull, [objNull]]];

if (!isServer || {isNull _unit} || {[_unit, SIGNAL_DETONATOR] call FUNC(getFrequency) >= 0}) exitWith {};

private _frequency = [_explosive, SIGNAL_EXPLOSIVE] call FUNC(getFrequency);

// The explosive has no signal if it was armed while the setting was off
if (_frequency < 0) then {
    _frequency = call FUNC(randomFrequency);
};

[CROWS_EVENT_ADD_BEACON, [_unit, _frequency + DETONATOR_OFFSET, GVAR(detonatorRange), SIGNAL_DETONATOR]] call CBA_fnc_localEvent;

[{
    params ["_unit"];
    [CROWS_EVENT_REMOVE_BEACON, [_unit, SIGNAL_DETONATOR]] call CBA_fnc_localEvent;
}, [_unit], GVAR(detonatorDuration)] call CBA_fnc_waitAndExecute;
