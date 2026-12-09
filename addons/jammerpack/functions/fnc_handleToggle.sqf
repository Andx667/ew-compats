#include "..\script_component.hpp"
/*
 * Author: Andx
 * Switches the jammer backpack a unit wears on or off. The state is the public variable ewc_jammerpack_on on the
 * backpack, so it stays with the backpack when it is dropped or taken by someone else. Switching on creates the
 * emitter, the radio jammer of Crow's, which fnc_updateEmitters keeps on whatever holds the backpack; switching off
 * removes it. Needs a living unit that wears the backpack.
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

if (!alive _unit || {!([_unit] call FUNC(hasJammer))}) exitWith {};

private _backpack = backpackContainer _unit;

if ((_backpack getVariable [QGVAR(on), false]) isEqualTo _on) exitWith {};

_backpack setVariable [QGVAR(on), _on, true];

if (_on) then {
    private _emitter = createVehicle [QGVAR(emitter), [0, 0, 0], [], 0, "CAN_COLLIDE"];
    _emitter attachTo [_unit, EMITTER_OFFSET];

    [_emitter, true, JAMMER_RADIUS] call EFUNC(common,setJammer);

    GVAR(active) pushBack [_backpack, _emitter];

    if (GVAR(pfh) == -1) then {
        GVAR(pfh) = [LINKFUNC(updateEmitters), EMITTER_INTERVAL] call CBA_fnc_addPerFrameHandler;
    };
} else {
    private _index = GVAR(active) findIf {(_x select 0) isEqualTo _backpack};

    if (_index != -1) then {
        [(GVAR(active) deleteAt _index) select 1] call FUNC(removeEmitter);
    };
};

[_unit, getText (configFile >> "CfgVehicles" >> QGVAR(backpack) >> "displayName"), _on] call EFUNC(common,notifyState);
