class CfgVehicles {
    class Bag_Base;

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
};
