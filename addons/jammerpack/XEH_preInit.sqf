#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"

// Trigger item class -> is it an ACE detonator, see fnc_handleDetonation
GVAR(detonators) = createHashMap;

// Emitters of the switched on backpacks, on every machine (XEH init of ewc_jammerpack_emitter). Deleted ones turn into
// objNull and are dropped by fnc_handleDetonation
GVAR(emitters) = [];

if (isServer) then {
    // Switched on backpacks, [backpack, emitter], and the per-frame handler that keeps their emitters on whatever holds
    // them (fnc_updateEmitters), -1 while none is on
    GVAR(active) = [];
    GVAR(pfh) = -1;
};

ADDON = true;
