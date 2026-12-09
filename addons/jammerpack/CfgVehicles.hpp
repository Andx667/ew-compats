class CfgVehicles {
    class Bag_Base;
    class Helper_Base_F;

    // A backpack that is a jammer while it is switched on, see fnc_hasJammer: every backpack that inherits from it is
    // one, so another mod can retexture it with a class of its own. Model by Dooms5555 (CC BY 4.0), see data/LICENSE
    class GVAR(backpack): Bag_Base {
        scope = 2;
        scopeCurator = 2;
        author = "Dooms5555, Andx";
        displayName = CSTRING(backpack);
        descriptionShort = CSTRING(backpack_description);
        model = QPATHTOF(data\jammerpack.p3d);
        picture = QPATHTOF(data\ui\jammerpack_ca.paa);
        hiddenSelections[] = {};
        hiddenSelectionsTextures[] = {};
        // The electronics take most of the space
        maximumLoad = 80;
        mass = 80;
    };

    // Invisible object that is the jammer of a switched on backpack, attached to whatever holds the backpack (fnc_updateEmitters).
    // The backpack itself can't be the jammer: it is a proxy, not an object in the world. Helper_Base_F like ACE's
    // dummies, not a helipad, which AI helicopters would take for a landing spot. It is never destroyed (destrType), so
    // Crow's, which drops jammers that are not alive, keeps it
    class GVAR(emitter): Helper_Base_F {
        scope = 1;
        scopeCurator = 0;
        author = AUTHOR;
        displayName = "";
        model = "\A3\Weapons_F\empty.p3d";
        hiddenSelections[] = {};
        hiddenSelectionsTextures[] = {};
    };
};
