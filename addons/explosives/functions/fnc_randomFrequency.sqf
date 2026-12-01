#include "..\script_component.hpp"
/*
 * Author: Andx
 * Returns a random frequency for an explosive in the band of the experimental antenna. It leaves room at the upper end
 * for the detonator, which is DETONATOR_OFFSET above its explosive.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Frequency in MHz <NUMBER>
 *
 * Example:
 * call ewc_explosives_fnc_randomFrequency
 *
 * Public: No
 */

private _bands = missionNamespace getVariable CROWS_VAR_FREQUENCY_RANGE;
(_bands select BAND_EXPERIMENTAL) params ["_min", "_max"];

_min + random (_max - _min - DETONATOR_OFFSET)
