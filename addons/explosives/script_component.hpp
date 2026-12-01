#define COMPONENT explosives
#define COMPONENT_BEAUTIFIED Explosives

#include "\z\ewc\addons\main\script_mod.hpp"
#include "\z\ewc\addons\main\script_macros.hpp"

// Types of our Spectrum signals, any text works that Crows does not use itself
#define SIGNAL_EXPLOSIVE "ewc_explosive"
#define SIGNAL_DETONATOR "ewc_detonator"

// Index of the experimental antenna in the bands of Crows (520 to 1090 MHz), away from its radio and drone signals
#define BAND_EXPERIMENTAL 1
// MHz the signal of a detonator is above the one of its explosive: close enough to match them, but not on top of it
#define DETONATOR_OFFSET 0.5

#define CROWS_EVENT_REMOVE_BEACON "crowsEW_spectrum_removeBeacon"

// Documented events of ACE explosives
#define ACE_EVENT_CLACKER_ADDED "ace_explosives_clackerAdded"
#define ACE_EVENT_DEFUSE "ace_explosives_defuse"
// Internal event of ACE, its payload can change: [code, [explosive, fuse time]]. Global, raised when an explosive gets a
// cellphone trigger. ACE has no documented event for that
#define ACE_EVENT_CELLPHONE_ADDED "ace_explosives_broadcastCellphoneInfo"
