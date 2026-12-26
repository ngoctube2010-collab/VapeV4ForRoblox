local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Sets.Hollowmere.Blockers)
require(v1.Shared.Sets.Blockers)
local v3 = v2.specs
local v4 = {
	["FacadeWall"] = {
		["decor"] = {
			["Dressing"] = true
		}
	},
	["RubblePile"] = {},
	["CarWreck"] = {}
}
local v5 = {
	["leaves"] = {
		["Tree"] = {
			2,
			3,
			4,
			5
		}
	}
}
v4.Planter = v5
v4.Thicket = v3.Thicket
v4.RuinWall = v3.RuinWall
v4.RockStack = {
	["model"] = "RockStackSlate",
	["decor"] = nil,
	["leafy"] = nil,
	["decor"] = {
		["Moss"] = true
	},
	["leafy"] = { "Moss" }
}
v4.Hedge = v3.Hedge
return {
	["specs"] = v4
}