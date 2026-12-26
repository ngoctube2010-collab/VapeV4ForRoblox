local v1 = {
	["name"] = "LeatherSatchel",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 480,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7E5234",
		"A0704A",
		"E2CFA0",
		"5E3C26",
		"C9A23A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Bag",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 206,
	["triangles"] = 356,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.58, 0.3, -0.26 },
	["hi"] = { 0.58, 1.14, 0.311 },
	["areas"] = {
		3.274,
		2.933,
		0.039,
		0.095
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.7, 0 },
			["size"] = { 1.12, 0.8, 0.48 }
		}
	}
}
local v4 = {
	["name"] = "Buckle",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 68,
	["triangles"] = 124,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.6148, 0.385, -0.0156 },
	["hi"] = { 0.6148, 1.7354, 0.345 },
	["areas"] = {
		[4] = 0.403,
		[5] = 0.059
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 0.46, 0.315 },
			["size"] = { 0.17, 0.15, 0.03 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 1.66, 0 },
			["size"] = { 0.6, 0.06, 0.08 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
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
			0,
			1,
			0,
			0,
			0,
			-1,
			-1,
			0,
			0
		}
	},
	{
		["name"] = "Mouth",
		["frame"] = nil,
		["frame"] = {
			0,
			1.74,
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
		["name"] = "Head",
		["frame"] = nil,
		["frame"] = {
			0,
			1.74,
			-0.15,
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