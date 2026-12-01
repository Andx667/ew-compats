private _category = [LELSTRING(main,displayName), LLSTRING(category)];

// All the settings are global: the server decides, so everybody gets the same rules
[
    QGVAR(enable),
    "CHECKBOX",
    [LLSTRING(setting_enable), LLSTRING(setting_enable_tooltip)],
    _category,
    true,
    true
] call CBA_fnc_addSetting;

[
    QGVAR(explosiveRange),
    "SLIDER",
    [LLSTRING(setting_explosiveRange), LLSTRING(setting_explosiveRange_tooltip)],
    _category,
    [10, 1000, 75, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(detonatorRange),
    "SLIDER",
    [LLSTRING(setting_detonatorRange), LLSTRING(setting_detonatorRange_tooltip)],
    _category,
    [50, 5000, 1000, 0],
    true
] call CBA_fnc_addSetting;

[
    QGVAR(detonatorDuration),
    "SLIDER",
    [LLSTRING(setting_detonatorDuration), LLSTRING(setting_detonatorDuration_tooltip)],
    _category,
    [1, 60, 8, 0],
    true
] call CBA_fnc_addSetting;
