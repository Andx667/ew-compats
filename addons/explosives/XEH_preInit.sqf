#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"

#include "initSettings.inc.sqf"

// Registered in preInit, not postInit: an init field in the editor can connect an explosive to a detonator
// ACE raises the event only on the machine that connects it, and not for a placed cellphone explosive, see below
[ACE_EVENT_CLACKER_ADDED, {
    params ["", "_explosive"];

    [QGVAR(armed), [_explosive]] call CBA_fnc_serverEvent;
}] call CBA_fnc_addEventHandler;

if (isServer) then {
    [QGVAR(armed), LINKFUNC(addSignal)] call CBA_fnc_addEventHandler;
    [QGVAR(transmitted), LINKFUNC(onTransmitted)] call CBA_fnc_addEventHandler;

    [ACE_EVENT_CELLPHONE_ADDED, {
        params ["", ["_data", [], [[]]]];
        _data params [["_explosive", objNull, [objNull]]];

        [_explosive] call FUNC(addSignal);
    }] call CBA_fnc_addEventHandler;

    // Crows removes the signal of a deleted explosive by itself, this covers one that is still there after the defusal
    [ACE_EVENT_DEFUSE, {
        params ["_explosive"];

        // Removing sends all signals to every client, so only if there is one
        if ([_explosive, SIGNAL_EXPLOSIVE] call FUNC(getFrequency) >= 0) then {
            [CROWS_EVENT_REMOVE_BEACON, [_explosive, SIGNAL_EXPLOSIVE]] call CBA_fnc_localEvent;
        };
    }] call CBA_fnc_addEventHandler;
};

ADDON = true;
