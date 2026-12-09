#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        // ewc_satcom for its radius setting
        requiredAddons[] = {"ewc_common", "ewc_satcom", "crowsEW_main", "ctb_satcom"};
        author = AUTHOR;
        authors[] = {"Andx"};
        url = "https://github.com/Andx667/ew-compats";
        VERSION_CONFIG;

        skipWhenMissingDependencies = 1;
    };
};

#include "CfgEventHandlers.hpp"
