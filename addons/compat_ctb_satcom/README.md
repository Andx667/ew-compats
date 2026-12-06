# Compat CTB SATCOM

The deployed antenna of [CTB ACRE UHF SATCOM Antenna](https://steamcommunity.com/sharedfiles/filedetails/?id=3733192126) is a SATCOM of Crow's Electronic Warfare: players within its radius get a boosted radio signal and cannot be jammed.

## How it works

- A CBA `InitPost` event handler on the deployed antenna (`ctb_satcom_deployed`, `serverInit`) calls `ewc_common_fnc_setSatcom` with the radius of the satcom addon's setting `ewc_satcom_radius`. So it is a satcom for as long as the object exists, whether a player deployed it or it was placed in the editor or by Zeus, and whether a radio is connected or not.
- No code of our own beyond that: the mod deletes the object when it is picked up, and Crow's removes the satcom of a deleted or destroyed object by itself.
- The ACRE2 connection of the antenna (ground spike antenna, range) stays the mod's.

## Dependencies

- [CTB ACRE UHF SATCOM Antenna](https://steamcommunity.com/sharedfiles/filedetails/?id=3733192126) (`ctb_satcom`)
- [Crow's Electronic Warfare](https://steamcommunity.com/sharedfiles/filedetails/?id=2515887728) (`crowsEW_main`), through `ewc_common_fnc_setSatcom`
- The `satcom` addon of this mod (`ewc_satcom`, needs ACE3) for the radius setting. Both mods need ACE3 themselves

## Maintainer

- Andx
