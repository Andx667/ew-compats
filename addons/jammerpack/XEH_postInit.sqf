#include "script_component.hpp"

// ACE asks the handlers on the machine of the unit that triggers, so every machine needs it
[LINKFUNC(handleDetonation)] call ace_explosives_fnc_addDetonateHandler;

if (isServer) then {
    [QGVAR(toggle), LINKFUNC(handleToggle)] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    call FUNC(addActions);
};
