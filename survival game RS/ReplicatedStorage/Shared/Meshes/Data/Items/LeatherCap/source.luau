local v1 = {
	["name"] = "LeatherCap",
	["group"] = "Items",
	["class"] = "armour_head",
	["triangles"] = 352,
	["hash"] = "d0103790f2467c8e",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7E5536",
		"3A2618",
		"5A3A26",
		"9C6E46",
		"E2CFA0"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 228,
	["triangles"] = 352,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.909, -0.2545, -0.902 },
	["hi"] = { 0.909, 1.04, 0.89 },
	["areas"] = {
		4.408,
		5.288,
		2.16,
		2.167,
		0.038
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.868, 0 },
			["size"] = { 1.24, 0.265, 1.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -0.74, 0.71, 0 },
			["size"] = { 0.24, 0.18, 1.72 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -0.798, 0.46, 0 },
			["size"] = { 0.125, 0.32, 1.72 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0.74, 0.71, 0 },
			["size"] = { 0.24, 0.18, 1.72 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0.798, 0.46, 0 },
			["size"] = { 0.125, 0.32, 1.72 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.71, -0.74 },
			["size"] = { 1.24, 0.18, 0.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.71, 0.74 },
			["size"] = { 1.24, 0.18, 0.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.46, -0.798 },
			["size"] = { 1.72, 0.32, 0.125 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.46, 0.798 },
			["size"] = { 1.72, 0.32, 0.125 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Grip",
		["joint"] = nil,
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
		["joint"] = nil,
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