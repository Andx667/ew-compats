#include "..\script_component.hpp"
/*
 * Author: Andx
 * Per-frame handler (every EMITTER_INTERVAL s) while at least one backpack is switched on: attaches each emitter to
 * whatever holds its backpack now, a unit, a corpse, the weapon holder of a dropped backpack or a vehicle, and removes
 * the emitters of backpacks that were deleted or switched off. Removes itself when no backpack is on any more.
 * SERVER ONLY.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * [LINKFUNC(updateEmitters), 1] call CBA_fnc_addPerFrameHandler
 *
 * Public: No
 */

GVAR(active) = GVAR(active) select {
    _x params ["_backpack", "_emitter"];

    private _keep = !isNull _backpack && {!isNull _emitter} && {_backpack getVariable [QGVAR(on), false]};

    if (_keep) then {
        // The weapon holder of a dropped backpack, the vehicle it is stored in or the dead unit that wears it.
        // The wiki does not say what it is for a living unit, so search the wearer if it is nothing
        private _holder = objectParent _backpack;

        if (isNull _holder) then {
            private _index = allUnits findIf {backpackContainer _x isEqualTo _backpack};

            if (_index != -1) then {
                _holder = allUnits select _index;
            };
        };

        // At the origin of the holder: an offset is in its model space, and the weapon holder of a dropped backpack
        // lies tipped over, so "up" would put the emitter a metre beside the backpack
        if (!isNull _holder && {attachedTo _emitter isNotEqualTo _holder}) then {
            _emitter attachTo [_holder, [0, 0, 0]];
        };
    } else {
        // The backpack was deleted, or Zeus deleted the emitter: the backpack is off
        if (!isNull _backpack) then {
            _backpack setVariable [QGVAR(on), false, true];
        };

        [_emitter] call FUNC(removeEmitter);
    };

    _keep
};

if (GVAR(active) isEqualTo []) then {
    [GVAR(pfh)] call CBA_fnc_removePerFrameHandler;
    GVAR(pfh) = -1;
};
