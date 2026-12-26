local v1 = {
	["name"] = "PitPillar",
	["group"] = "Pit",
	["class"] = "kit",
	["triangles"] = 604,
	["hash"] = "ffb0093a373f5cdf",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E8F8C",
		"4E4F4C",
		"7D7C76",
		"5E5F5C",
		"7A7B78",
		"17181A",
		"E0A21A",
		"3B3F44",
		"565B62"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Pillar",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 536,
	["triangles"] = 468,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.1, 0, -3.16 },
	["hi"] = { 3.1, 14, 3.16 },
	["areas"] = {
		361.979,
		15.01,
		143.775,
		3.344,
		12.757,
		10.362,
		7.364,
		62.362,
		0.51
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 7, 0 },
			["size"] = { 6, 14, 6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 0.5, 0 },
			["size"] = { 6.2, 1, 6.2 }
		}
	}
}
local v4 = {
	["name"] = "Cap",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 136,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.4, 13.88, -3.4 },
	["hi"] = { 3.4, 14.85, 3.4 },
	["areas"] = {
		[8] = 111.02,
		[9] = 85.435
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 14.4, 0 },
			["size"] = { 6.8, 0.8, 6.8 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Strip",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			12,
			-3,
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