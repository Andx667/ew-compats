class Extended_PreInit_EventHandlers {
    class ADDON {
        init = QUOTE(call COMPILE_SCRIPT(XEH_preInit));
    };
};

class Extended_PostInit_EventHandlers {
    class ADDON {
        init = QUOTE(call COMPILE_SCRIPT(XEH_postInit));
    };
};

class Extended_Init_EventHandlers {
    // Every machine, joining players too, keeps its own list of the emitters for fnc_handleDetonation
    class GVAR(emitter) {
        class ADDON {
            init = QUOTE(GVAR(emitters) pushBack (_this select 0));
        };
    };
};
