local v1 = require("../../Config/Palette")
local v_u_2 = {}
local v3 = table.freeze
local v4 = {
	["BronzeHelm"] = {
		["materials"] = {
			["Shell"] = "Metal",
			["Trim"] = "Metal"
		}
	},
	["BronzeCuirass"] = {
		["materials"] = {
			["Shell"] = "Metal",
			["Trim"] = "Metal",
			["PauldronL"] = "Metal",
			["PauldronR"] = "Metal"
		}
	},
	["ConstructVisor"] = {
		["materials"] = {
			["Light"] = "Neon"
		}
	},
	["ConstructVest"] = {
		["materials"] = {
			["Light"] = "Neon"
		}
	},
	["Laurel"] = {
		["materials"] = {
			["Shell"] = "Metal"
		}
	},
	["BushBundle"] = {
		["shades"] = {
			["Leaves"] = "B4BEAA"
		}
	},
	["BearTrap"] = {
		["materials"] = {
			["Plate"] = "CorrodedMetal",
			["JawA"] = "CorrodedMetal",
			["JawB"] = "CorrodedMetal"
		}
	},
	["BushDeployed"] = {
		["materials"] = {
			["Leaves"] = "Grass",
			["Twig"] = "Wood"
		}
	},
	["VitalSerum"] = {
		["materials"] = {
			["Steel"] = "Metal",
			["Needle"] = "Metal",
			["Window"] = "Glass"
		}
	},
	["ConstructStim"] = {
		["materials"] = {
			["Steel"] = "Metal",
			["Needle"] = "Metal",
			["Window"] = "Glass"
		}
	},
	["Ration"] = {
		["materials"] = {
			["Band"] = "Metal"
		}
	},
	["ArbiterMask"] = {
		["materials"] = {
			["Eye"] = "Neon",
			["Rim"] = "Metal"
		}
	},
	["ConstructHeart"] = {
		["materials"] = {
			["Core"] = "Neon",
			["Steel"] = "Metal"
		}
	}
}
local v5 = {
	["materials"] = {
		["Lens"] = "Neon"
	},
	["lights"] = {
		{
			["socket"] = "Lamp",
			["class"] = "SpotLight",
			["color"] = nil,
			["brightness"] = 2,
			["range"] = 22,
			["angle"] = 55,
			["color"] = v1.Searchlight
		}
	}
}
v4.ConstructDrone = v5
v_u_2.byModel = v3(v4)
local v6 = v1.Rarity.LEGENDARY
local v7 = table.freeze
local v8 = {}
local v9 = {
	["palette"] = {
		v6,
		"#B8862A",
		"#D09E32",
		"#F0C860",
		"#F4D27A",
		"#DDA838",
		"#E8C870"
	},
	["accents"] = {
		{
			["shape"] = "Ball",
			["size"] = nil,
			["at"] = nil,
			["color"] = "#FFFFFF",
			["size"] = { 0.1, 0.1, 0.1 },
			["at"] = { -0.1, 0.62, -0.15 }
		}
	}
}
v8.golden_apple = v9
v_u_2.byItem = v7(v8)
function v_u_2.of(p10, p11) -- name: of
	-- upvalues: (copy) v_u_2
	return v_u_2.byItem[p10] or v_u_2.byModel[p11]
end
function v_u_2.primitives(p12) -- name: primitives
	local v13
	if p12 == nil then
		v13 = false
	else
		v13 = p12.palette ~= nil and true or p12.accents ~= nil
	end
	return v13
end
return table.freeze(v_u_2)