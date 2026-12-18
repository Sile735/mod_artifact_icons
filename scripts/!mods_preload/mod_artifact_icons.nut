// Artifact Icons - preload / registration
// An add-on for Camps and Artifacts. Its artifacts use the game's famed item icons, so they look like famed items. This
// mod gives every artifact weapon, shield, armor and helmet its own icon: the same art and the same red famed glow, with
// blue stars over it. It only changes which picture is shown: nothing is saved, so it can be added or removed any time.

::ArtifactIcons <- {
	ID = "mod_artifact_icons",
	Name = "Artifact Icons",
	Version = "0.1.0",

	Folder = "artifact/",	// the starry icons are in gfx/ui/items/artifact/, under the same path as the original icon
	Icons = {},				// the icons that have a starry version (artifact_icons/icons.nut)

	Bases = [				// what every artifact of Camps and Artifacts is built on
		"scripts/items/weapons/artifact/artifact_weapon",
		"scripts/items/shields/artifact/artifact_shield",
		"scripts/items/armor/artifact/artifact_armor",
		"scripts/items/helmets/artifact/artifact_helmet"
	],

	// The starry version of an icon. An icon without one stays as it is (e.g. the empty bag of thrown weapons, or a look
	// that another mod adds).
	getStarry = function( _icon )
	{
		return _icon != null && _icon in this.Icons ? this.Folder + _icon : _icon;
	}
};

::include("artifact_icons/icons.nut");

::ArtifactIcons.HooksMod <- ::Hooks.register(::ArtifactIcons.ID, ::ArtifactIcons.Version, ::ArtifactIcons.Name);
::ArtifactIcons.HooksMod.require(["mod_camps_and_artifacts"]);

::ArtifactIcons.HooksMod.queue([">mod_camps_and_artifacts"], function() {
	foreach (script in ::ArtifactIcons.Bases)
	{
		::ArtifactIcons.HooksMod.hook(script, function(q) {
			q.getIcon = @(__original) function()
			{
				return ::ArtifactIcons.getStarry(__original());
			}

			q.getIconLarge = @(__original) function()
			{
				return ::ArtifactIcons.getStarry(__original());
			}
		});
	}
});
