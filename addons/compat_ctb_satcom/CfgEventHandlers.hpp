// The deployed antenna is a satcom of Crow's while it stands. Crow's removes it when the antenna is picked up
// (the mod deletes the object) or destroyed
class Extended_InitPost_EventHandlers {
    class ctb_satcom_deployed {
        class ADDON {
            serverInit = QUOTE([ARR_3(_this select 0,true,EGVAR(satcom,radius))] call EFUNC(common,setSatcom));
        };
    };
};
