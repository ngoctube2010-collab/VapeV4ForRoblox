local v1 = game:GetService("ReplicatedStorage")
require(v1.Shared.Sets.Blockers)
local v2 = {
	["Hoodoo"] = {},
	["Wagon"] = {},
	["AdobeWall"] = {},
	["CrateStack"] = {},
	["RockStack"] = {
		["model"] = "RockStackSandstone"
	},
	["HayWall"] = {
		["decor"] = {
			["Twine"] = true,
			["Loose"] = true
		}
	}
}
return {
	["specs"] = v2
}