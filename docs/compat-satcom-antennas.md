# Compat SATCOM Antennas

The SATCOM antennas of two ACRE2 mods are a SATCOM of Crow's Electronic Warfare while they stand, like the [satcom dishes](satcom.md) of this mod: every player within the radius has a boosted radio signal and cannot be jammed.

| Mod | Antenna | Addon |
|---|---|---|
| [[AZM-9GU] Satcom for ACRE2](https://steamcommunity.com/sharedfiles/filedetails/?id=3670774478) | [AZM-9GU] SatCom ACRE | `compat_azm_satcom` |
| [CTB ACRE UHF SATCOM Antenna](https://steamcommunity.com/sharedfiles/filedetails/?id=3733192126) | CTB Portable UHF SATCOM Antenna | `compat_ctb_satcom` |

Each addon is loaded only with its mod.

## Using it

Deploy and pick up the antenna as the mod describes (ACE self-interaction). It is a satcom from the moment it stands until it is picked up or destroyed, whether a radio is connected to it or not. Antennas placed in the editor or by Zeus are satcoms too.

Connecting a radio to the antenna (ACRE2's ground spike antenna) works as before: that is the mod's own range boost, separate from the satcom of Crow's.

## Settings

The radius is the [satcom addon's](satcom.md#settings) setting **Satcom radius** (`ewc_satcom_radius`, 20 m by default), applied to antennas deployed afterwards.

!!! warning "ACRE in multiplayer"
    With ACRE, the SATCOM of Crow's Electronic Warfare only boosts players on a dedicated server, or anybody but the host, with [Crow's PR #196](https://github.com/Crowdedlight/Crows-Electronic-Warfare/pull/196).

## Dependencies

- The mod of the antenna, which needs ACE3 and ACRE2
- [Crow's Electronic Warfare](https://steamcommunity.com/sharedfiles/filedetails/?id=2515887728)
