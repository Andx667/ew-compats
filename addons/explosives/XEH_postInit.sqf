#include "script_component.hpp"

// ACE runs the handlers on the machine that detonates, so every machine needs it
[LINKFUNC(onDetonate)] call ace_explosives_fnc_addDetonateHandler;
