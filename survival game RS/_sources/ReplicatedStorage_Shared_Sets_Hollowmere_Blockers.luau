local v1 = game:GetService("ReplicatedStorage")
require(v1.Shared.Logic.MapGen.Types)
local v_u_2 = require(v1.Shared.Sets.Blockers)
local v3 = {}
local v_u_4 = {
	["Hedge"] = {
		["decor"] = nil,
		["leafy"] = nil,
		["seeThrough"] = true,
		["decor"] = {
			["Stems"] = true
		},
		["leafy"] = { "Leaves" }
	},
	["Barricade"] = {},
	["RuinWall"] = {
		["decor"] = {
			["Moss"] = true,
			["Rubble"] = true
		},
		["leafy"] = { "Moss" }
	},
	["HayWall"] = {
		["decor"] = {
			["Twine"] = true,
			["Loose"] = true
		}
	},
	["RockStack"] = {
		["decor"] = {
			["Moss"] = true
		},
		["leafy"] = { "Moss" }
	},
	["Thicket"] = {
		["decor"] = nil,
		["leafy"] = nil,
		["seeThrough"] = true,
		["decor"] = {
			["Crown"] = true
		},
		["leafy"] = { "Undergrowth", "Crown" }
	}
}
v3.specs = v_u_4
v3.kinds = v_u_4
function v3.parts(p5) -- name: parts
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	return v_u_4[p5] == nil and 0 or v_u_2.parts(p5)
end
function v3.build(p6, p7, p8) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_4
	return v_u_2.build(p6, p7, p8, v_u_4)
end
return v3