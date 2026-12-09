#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"

// Trigger item class -> is it an ACE detonator, see fnc_handleDetonation
GVAR(detonators) = createHashMap;

ADDON = true;
