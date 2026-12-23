// Artifact Icons - preload / registration
// An add-on for Camps and Artifacts. Its artifacts use the game's famed item icons, so they look like famed items. This
// mod gives every artifact weapon, shield, armor and helmet its own icon: the same art, with a regal purple glow (the
// colour of the Alp necklace) instead of the red famed one, or (mod setting) a dark blue glow, or the red glow with faint
// rays of light. It only changes which picture is shown: nothing is saved with an item, so it can be added or removed
// any time.

::ArtifactIcons <- {
	ID = "mod_artifact_icons",
	Name = "Artifact Icons",
	Version = "0.3.1",

	// Where each look's icons are: in gfx/ui/items/<folder>, under the same path as the original icon
	Looks = {
		["Purple glow"] = "artifact_purple/",
		["Blue glow"] = "artifact/",
		["Red rays"] = "artifact_red/"
	},
	DefaultLook = "Purple glow",
	Icons = {},				// the icons that have an artifact version (artifact_icons/icons.nut)

	Bases = [				// what every artifact of Camps and Artifacts is built on
		"scripts/items/weapons/artifact/artifact_weapon",
		"scripts/items/shields/artifact/artifact_shield",
		"scripts/items/armor/artifact/artifact_armor",
		"scripts/items/helmets/artifact/artifact_helmet"
	],

	// The folder of the look chosen in the mod settings. Famed Weapons asks for it too, for its own artifact weapons.
	getFolder = function()
	{
		local look = "Mod" in this ? this.Mod.ModSettings.getSetting("Look").getValue() : this.DefaultLook;
		return look in this.Looks ? this.Looks[look] : this.Looks[this.DefaultLook];
	},

	// The artifact version of an icon. An icon without one stays as it is (e.g. the empty bag of thrown weapons, or a
	// look that another mod adds).
	getArtifactIcon = function( _icon )
	{
		return _icon != null && _icon in this.Icons ? this.getFolder() + _icon : _icon;
	}
};

::include("artifact_icons/icons.nut");

::ArtifactIcons.HooksMod <- ::Hooks.register(::ArtifactIcons.ID, ::ArtifactIcons.Version, ::ArtifactIcons.Name);
::ArtifactIcons.HooksMod.require(["mod_msu", "mod_camps_and_artifacts"]);

::ArtifactIcons.HooksMod.queue([">mod_msu", ">mod_camps_and_artifacts"], function() {
	::ArtifactIcons.Mod <- ::MSU.Class.Mod(::ArtifactIcons.ID, ::ArtifactIcons.Version, ::ArtifactIcons.Name);
	::ArtifactIcons.Mod.ModSettings.addPage("General").addEnumSetting("Look", ::ArtifactIcons.DefaultLook, ["Purple glow", "Blue glow", "Red rays"], "Artifact look",
		"How artifacts stand out from famed items.\n\nPurple glow: a regal purple glow with a few sparkling stars, like the Alp necklace, instead of the red one.\n\nBlue glow: a dark blue glow instead of the red one.\n\nRed rays: the red glow of famed items, with faint rays of light behind the item.");

	foreach (script in ::ArtifactIcons.Bases)
	{
		::ArtifactIcons.HooksMod.hook(script, function(q) {
			q.getIcon = @(__original) function()
			{
				return ::ArtifactIcons.getArtifactIcon(__original());
			}

			q.getIconLarge = @(__original) function()
			{
				return ::ArtifactIcons.getArtifactIcon(__original());
			}
		});
	}
});
