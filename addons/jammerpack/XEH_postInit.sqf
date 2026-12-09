#include "script_component.hpp"

// ACE asks the handlers on the machine of the unit that triggers, so every machine needs it
[LINKFUNC(handleDetonation)] call ace_explosives_fnc_addDetonateHandler;

if (isServer) then {
    [QGVAR(toggle), LINKFUNC(handleToggle)] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    call FUNC(addActions);

    // A jammer that is on stops when its backpack is taken off, dropped or swapped. The radio jammer of Crow's sits on
    // the unit, it would go on without the backpack
    ["loadout", {
        params ["_unit"];

        if (_unit getVariable [QGVAR(on), false] && {!([_unit] call FUNC(hasJammer))}) then {
            [QGVAR(toggle), [_unit, false]] call CBA_fnc_serverEvent;
        };
    }] call CBA_fnc_addPlayerEventHandler;
};
