local v1 = {
	["name"] = "LeatherHood",
	["group"] = "Items",
	["class"] = "armour",
	["triangles"] = 576,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7E5536",
		"5A3A26",
		"E2CFA0",
		"5B5F64"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 328,
	["triangles"] = 576,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.85, -0.72, -0.795 },
	["hi"] = { 0.85, 0.9, 0.77 },
	["areas"] = {
		11.695,
		11.223,
		0.176,
		0.067
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.49, 0.02 },
			["size"] = { 1.44, 0.66, 1.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.16, 0.58 },
			["size"] = { 1.44, 0.92, 0.36 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0.72, -0.18, 0.07 },
			["size"] = { 0.2, 0.96, 0.86 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -0.72, -0.18, 0.07 },
			["size"] = { 0.2, 0.96, 0.86 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.23, 0 },
			["size"] = { 1.54, 0.18, 1.53 }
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