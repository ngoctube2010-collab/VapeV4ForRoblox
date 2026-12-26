local v1 = {
	["name"] = "CombatVest",
	["group"] = "Items",
	["class"] = "armour",
	["triangles"] = 540,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E6541",
		"474D33",
		"727A52",
		"26282A",
		"3E432D"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 312,
	["triangles"] = 540,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.07, -0.82, -0.895 },
	["hi"] = { 1.07, 1.04, 0.88 },
	["areas"] = {
		14.439,
		11.568,
		4.87,
		0.14,
		0.981
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.14, 0 },
			["size"] = { 1.9, 1.52, 1.36 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, -0.51, 0 },
			["size"] = { 2.14, 0.62, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, -0.26, -0.76 },
			["size"] = { 1.4, 0.64, 0.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -0.62, 0.96, 0 },
			["size"] = { 0.34, 0.16, 1.32 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0.62, 0.96, 0 },
			["size"] = { 0.34, 0.16, 1.32 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Grip",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}
	},
	{
		["name"] = "Support",
		["frame"] = nil,
		["frame"] = {
			0,
			-0.3,
			0,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}
	}
}
return v1