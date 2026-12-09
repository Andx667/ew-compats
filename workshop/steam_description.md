# EW Compats

**EW Compats** (EWC) connects other mods to Crow's Electronic Warfare, so their jammers and jamming effects work with its radio and spectrum systems.

## Requirements

- [CBA_A3](https://steamcommunity.com/sharedfiles/filedetails/?id=450814997)
- [Crow's Electronic Warfare](https://steamcommunity.com/sharedfiles/filedetails/?id=2515887728) 2.8.0 or later (not needed for the Boomerang of CUP and RHS USAF and the Acoustic Drone Detection)

Every feature below is skipped when the mod it extends is not loaded.

## Features

- **Acoustic Drone Detection** (no other mod needed) — editor or Zeus module that turns any object into an acoustic sensor. It hears drones from their sound (distance, terrain, weather and noise count), several sensors triangulate them, and the drones are tracked on the map or, with [cTab](https://steamcommunity.com/sharedfiles/filedetails/?id=3438246217), on the tablets
- **BFT Jamming** (needs [cTab](https://steamcommunity.com/sharedfiles/filedetails/?id=3438246217)) — editor and Zeus module that turns an object into a jammer for the Blue Force Tracker: blackout, position drift, both, or spoofed ghost units, detectable with the Spectrum Device
- **Wi-Fi Jamming** (needs [Advanced Equipment](https://steamcommunity.com/workshop/filedetails/?id=2888888564) 2.1.0.5 or later) — editor and Zeus module that turns an object into a jammer that cuts the wireless connections of AE3 laptops to AE3 routers, with an effective and a falloff radius, detectable with the Spectrum Device
- **Satcom Dishes** (needs [ACE3](https://steamcommunity.com/sharedfiles/filedetails/?id=463939057)) — four Satcom Dish items (black, olive, sand and a Starlink terminal) that a player deploys with ACE self-interaction. Players near a deployed dish have a boosted radio signal and cannot be jammed
- **Jammer Backpack** (needs [ACE3](https://steamcommunity.com/sharedfiles/filedetails/?id=463939057)) — a backpack that the wearer switches on with ACE self-interaction. While it is on, explosives within 10 m cannot be set off with a detonator and it jams radios. It keeps working when dropped, and whoever picks it up can switch it off
- **Jammer Control** (needs [Advanced Equipment](https://steamcommunity.com/workshop/filedetails/?id=2888888564) 2.1.0.5 or later) — the terminal command `jammer` on AE3 laptops lists and switches the jammers linked to the laptop's network, also over SSH. Jammers are linked with an editor or Zeus module
- **RF Exposure** (needs [ACE3](https://steamcommunity.com/sharedfiles/filedetails/?id=463939057), off by default) — staying close to an active jammer on foot gives a mild headache and then fatigue, somebody in a vehicle is safe
- **Dingo CG13** (needs [BWmod](https://steamcommunity.com/sharedfiles/filedetails/?id=1200127537)) — the CG13 also jams radios while its IED jammer is switched on, and every Dingo 2 gets a SATCOM switch that keeps the radios around it from being jammed while it stands still
- **CUP DUKE** (needs [CUP Vehicles](https://steamcommunity.com/sharedfiles/filedetails/?id=541888371)) — vehicles with a shown DUKE antenna get a DUKE switch (scroll wheel or ACE) that jams radios and IEDs
- **CUP Drones** (needs [CUP Vehicles](https://steamcommunity.com/sharedfiles/filedetails/?id=541888371)) — the MQ-9 and Pchela-1T can be jammed by drone jammers and show on the Spectrum Device
- **CUP Boomerang** (needs [CUP Vehicles](https://steamcommunity.com/sharedfiles/filedetails/?id=541888371), not Crow's Electronic Warfare) — vehicles with a Boomerang shot finder get shot detection with a hint and map markers
- **RHS USAF DUKE** (needs [RHS USAF](https://steamcommunity.com/sharedfiles/filedetails/?id=843577117)) — vehicles with a DUKE also jam radios while it is online, including reduced range with damaged antennas. The Stryker family gets the DUKE that RHS shows but does not implement
- **RHS USAF Boomerang** (needs [RHS USAF](https://steamcommunity.com/sharedfiles/filedetails/?id=843577117), not Crow's Electronic Warfare) — the M1245 SOCOM vehicles get shot detection with a hint and map markers
- **RHS AFRF R-142N** (needs [RHS AFRF](https://steamcommunity.com/sharedfiles/filedetails/?id=843425103)) — the GAZ-66 (R-142N) jams radios and drones while its mast is deployed
- **RnT Fuchs Hummel** (needs [Redd'n'Tank Vehicles](https://steamcommunity.com/sharedfiles/filedetails/?id=1128145626)) — the Fuchs 1A4 Hummel, a jammer vehicle based on the Jäger with the 12 whip antennas of the real Störpanzer Hummel, jams radios while it is switched on
- **SATCOM antennas** (needs [[AZM-9GU] Satcom for ACRE2](https://steamcommunity.com/sharedfiles/filedetails/?id=3670774478) or [CTB ACRE UHF SATCOM Antenna](https://steamcommunity.com/sharedfiles/filedetails/?id=3733192126)) — their deployed antennas are SATCOMs: players near one have a boosted radio signal and cannot be jammed

Radio jamming needs [ACRE](https://steamcommunity.com/sharedfiles/filedetails/?id=751965892). Crow's Electronic Warfare only works in multiplayer.

## Source & Issues

Fully open-source. Bug reports, feature requests, and contributions are all welcome.

[GitHub Repository](https://github.com/Andx667/ew-compats)
[Documentation](https://andx667.github.io/ew-compats/)
[Report an Issue](https://github.com/Andx667/ew-compats/issues)
[Discord](https://discord.gg/ag4v6kxYAa)

Licensed under [MIT](https://github.com/Andx667/ew-compats/blob/main/LICENSE).

Credits: the Starlink terminal is based on [Starlink Satellite Dish](https://sketchfab.com/3d-models/starlink-satellite-dish-84476761b87546d2b23fecfaaf849326) by Malacodart, the Jammer Backpack on [PUBG style jammerpack](https://sketchfab.com/3d-models/pubg-style-jammerpack-58debccc31224042a0e39b83027e553e) by Dooms5555, the Hummel antennas on [Military Landvehicle Kit 1.2](https://sketchfab.com/3d-models/military-landvehicle-kit-12-cc0-91f495435f624d8b97a768f692aa6ce9) by britdawgmasterfunk, and the deploy icon is the satellite-dish icon of [Font Awesome Free](https://fontawesome.com), all under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).

---

Suchst du eine deutschsprachige Arma3 und Reforger Community? -> https://tacticalteam.de/mitmachen
