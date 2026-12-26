local v1 = {
	["name"] = "StashCase",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 148,
	["hash"] = "279709389db7961b",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E7A68",
		"4A6352",
		"36393D",
		"4E5257",
		"A08A4E",
		"37493D"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Case",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 152,
	["triangles"] = 148,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.2, 0, -3.68 },
	["hi"] = { 4.2, 5.8, 3.68 },
	["areas"] = {
		96.893,
		170.308,
		33.083,
		3.3,
		10.862,
		9.264
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 2.75, 3.5 },
			["size"] = { 8.34, 5.5, 0.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -4.02, 2.75, -0.15 },
			["size"] = { 0.3, 5.5, 7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 4.02, 2.75, -0.15 },
			["size"] = { 0.3, 5.5, 7 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["Glass1Size"] = nil,
	["Glass2Size"] = nil,
	["LidOpen"] = 100,
	["standoff"] = 1.75,
	["Glass1Size"] = { 7.74, 5.5 },
	["Glass2Size"] = { 8.02, 6.98 }
}
v1.sockets = {
	{
		["name"] = "Glass1",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			2.75,
			-3.5,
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
		["name"] = "Glass2",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			5.65,
			0,
			1,
			0,
			0,
			0,
			0,
			-1,
			0,
			1,
			0
		}
	},
	{
		["name"] = "Lid",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			5.65,
			3.5,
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