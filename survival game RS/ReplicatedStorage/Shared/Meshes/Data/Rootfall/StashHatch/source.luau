local v1 = {
	["name"] = "StashHatch",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 194,
	["hash"] = "ebc2677d38ea2791",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8A8C86",
		"6C6E69",
		"A2A39C",
		"36393D",
		"5C3826",
		"6E706B",
		"666863",
		"595A56",
		"545652",
		"3F6A36",
		"4E5257",
		"7A4B34"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Housing",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 164,
	["triangles"] = 128,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.37, 0, -3.86 },
	["hi"] = { 4.37, 7.12, 3.85 },
	["areas"] = {
		198.784,
		106.128,
		146.197,
		7.392,
		1.281,
		4.499,
		4.595,
		2.139,
		2.451,
		15.696
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -4.02, 3.3, 0 },
			["size"] = { 0.3, 6.6, 7.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 4.02, 3.3, 0 },
			["size"] = { 0.3, 6.6, 7.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 3.3, 3.5 },
			["size"] = { 7.74, 6.6, 0.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 6.8, 0 },
			["size"] = { 8.74, 0.4, 7.7 }
		}
	}
}
local v4 = {
	["name"] = "Lid",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 56,
	["triangles"] = 66,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.85, 0.02, -3.85 },
	["hi"] = { 3.85, 6.6, -3.35 },
	["areas"] = {
		[4] = 8.803,
		[11] = 109.059,
		[12] = 3.302
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 11,
			["cframe"] = { 0, 3.3, -3.5 },
			["size"] = { 7.8, 6.6, 0.3 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["LidOpen"] = -90,
	["standoff"] = 1.75
}
v1.sockets = {
	{
		["name"] = "Lid",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-3.5,
			0,
			1,
			0,
			1,
			0,
			0,
			0,
			0,
			-1
		}
	}
}
return v1