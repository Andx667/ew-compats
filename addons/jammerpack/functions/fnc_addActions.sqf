#include "..\script_component.hpp"
/*
 * Author: Andx
 * Adds the ACE self-actions that switch the jammer backpack on and off, under Equipment, shown while the player
 * wears one. Run once on every machine with an interface.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call ewc_jammerpack_fnc_addActions
 *
 * Public: No
 */

{
    _x params ["_turnOn", "_key", "_title"];

    private _action = [
        format ["%1_%2", QUOTE(ADDON), _key],
        _title,
        "\a3\ui_f\data\IGUI\Cfg\simpleTasks\types\radio_ca.paa",
        {[QGVAR(toggle), [_player, _this select 2]] call CBA_fnc_serverEvent},
        {
            [_player] call FUNC(hasJammer) && {((backpackContainer _player) getVariable [QGVAR(on), false]) isNotEqualTo (_this select 2)}
        },
        {},
        _turnOn
    ] call ace_interact_menu_fnc_createAction;

    ["CAManBase", 1, ["ACE_SelfActions", "ACE_Equipment"], _action, true] call ace_interact_menu_fnc_addActionToClass;
} forEach [[true, "activate", LLSTRING(action_activate)], [false, "deactivate", LLSTRING(action_deactivate)]];
