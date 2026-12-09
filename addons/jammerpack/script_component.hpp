#define COMPONENT jammerpack
#define COMPONENT_BEAUTIFIED Jammer Backpack

#include "\z\ewc\addons\main\script_mod.hpp"
#include "\z\ewc\addons\main\script_macros.hpp"

// Full radius of the jammer in m: remote detonations of explosives within it fail, and radios within it are jammed
// fully (Crow's adds its falloff beyond)
#define JAMMER_RADIUS 10

// Seconds between the checks of fnc_updateEmitters, how long an emitter can stay behind when its backpack changes hands
#define EMITTER_INTERVAL 1
