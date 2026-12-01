#include "..\script_component.hpp"
/*
 * Author: Andx
 * Gives an explosive that is connected to a detonator its Spectrum signal. Does nothing if it has one already, for
 * example because it is connected to a second detonator. Crows removes the signal when the explosive is gone.
 * SERVER ONLY.
 *
 * Arguments:
 * 0: Explosive <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_explosive] call ewc_explosives_fnc_addSignal
 *
 * Public: No
 */

params [["_explosive", objNull, [objNull]]];

if (!isServer || {isNull _explosive}) exitWith {};

// Crows registers its server event handlers in postInit, an init field in the editor can be earlier
[{CBA_missionTime > 0}, {
    params ["_explosive"];

    if (!GVAR(enable) || {isNull _explosive} || {[_explosive, SIGNAL_EXPLOSIVE] call FUNC(getFrequency) >= 0}) exitWith {};

    [CROWS_EVENT_ADD_BEACON, [_explosive, call FUNC(randomFrequency), GVAR(explosiveRange), SIGNAL_EXPLOSIVE]] call CBA_fnc_localEvent;
}, [_explosive]] call CBA_fnc_waitUntilAndExecute;
