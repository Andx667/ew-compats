# Explosives

ACE explosives that are connected to a detonator are signal sources in the Spectrum Device of Crow's Electronic Warfare. Whoever uses a detonator also becomes one for a few seconds. With the **experimental antenna** (520 to 1090 MHz) you can find an IED before it goes off, and the triggerman when it does.

!!! note "Gameplay, not electronics"
    A real detonator mostly transmits when it is used, as it does here. A real radio receiver is almost silent, so the constant signal of an explosive is a gameplay value. That is why its default range is short.

## How to use it

1. Search with the Spectrum Device and the experimental antenna. Within 75 m an explosive that is connected to a detonator shows up as a signal.
2. Note its frequency. Every explosive has its own random one.
3. When somebody sets it off, a second signal shows up **0.5 MHz above** it for 8 seconds. It is on the person with the detonator and can be received from up to 1000 m away.

These are the default ranges and duration. If somebody sets off several explosives at once there is only one detonator signal, next to the frequency of the first of them.

## Triggers

| Trigger | Signal of the explosive | Signal of the detonator |
|---|---|---|
| M57 and M152 firing devices (clackers) | yes | when they are used |
| Cellphone | yes | from the ringing, shortly before the explosion |
| Dead man's switch | yes | when it goes off. It ends after about a second if its carrier dies |
| Timer, pressure plate, tripwire, IR sensor | no | no |

Detonators of other mods work like the ones of ACE, if they have a trigger type (`ace_explosives_triggerType`).

Explosives placed in the editor have a signal once they are connected to a detonator with `ace_explosives_fnc_connectExplosive`. ACE only connects explosives whose ammo class has `ace_explosives_magazine`, like the satchel charge. The demolition charge of the base game has none, so ACE does not connect it.

## Settings

All settings are global (CBA addon options, `ewc_explosives_*`), so the server decides.

| Setting | Default | Purpose |
|---|---|---|
| Enable explosive signals | on | The feature. Turning it off does not remove signals that are already there. |
| Explosive signal range | 75 m | Distance from which the signal of an explosive can be received. Applied to explosives that are armed afterwards. |
| Detonator signal range | 1000 m | Distance from which the signal of a detonator can be received. Applied the next time one is used. |
| Detonator signal duration | 8 s | How long the signal stays on a unit that has used a detonator. |

## Good to know

- **The signals are visible to every side**, so your own charges show up as well.
- **Finding is not jamming.** The signals cannot be jammed, and this addon never blocks a detonation. To hold IEDs back use a jammer like the [DUKE](compat-cup-duke.md).
- **The signal ends with the explosive**, within about a second after it has exploded or was defused.
- **Attempts that fail may give no signal**: one that is out of range of the detonator never does, and one that another mod blocks might not.
- **A second detonation** while somebody still has the signal of the first one does not make it last longer.

!!! note "Coupling to other mods"
    The cellphone trigger uses an internal event of ACE, because ACE has no documented one for it. If an update of ACE changes it, explosives with a cellphone trigger have no signal any more, the rest still works. Checked against ACE 3.21.4 and Crow's Electronic Warfare 2.8.0.

## Dependencies

- [Crow's Electronic Warfare](https://github.com/Crowdedlight/Crows-Electronic-Warfare)
- [ACE3](https://github.com/acemod/ACE3)
