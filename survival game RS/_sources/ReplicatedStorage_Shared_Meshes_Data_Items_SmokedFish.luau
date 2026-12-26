local v1 = {
	["name"] = "SmokedFish",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 660,
	["hash"] = "cc9806ce349a03e3",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E3A1C",
		"4E3018",
		"6A4220",
		"5A3618",
		"8E5C2C",
		"B07A3E",
		"C99456",
		"6E3E1C",
		"3E2614",
		"CDBF9E",
		"3A2616",
		"B49A6A",
		"8E7850"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Body",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 134,
	["triangles"] = 264,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.37, 0.3113, -0.0773 },
	["hi"] = { 0.2172, 0.5387, 0.0773 },
	["areas"] = {
		0.004,
		0.032,
		0.033,
		0.022,
		0.075,
		0.033,
		0.011,
		0.021
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { -0.197, 0.425, 0 },
			["size"] = { 0.346, 0.211, 0.141 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0.08, 0.425, 0 },
			["size"] = { 0.231, 0.081, 0.055 }
		}
	}
}
local v4 = {
	["name"] = "Fins",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 98,
	["triangles"] = 160,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.34, 0.2837, -0.1164 },
	["hi"] = { 0.37, 0.6394, 0.1164 },
	["areas"] = {
		[9] = 0.125,
		[10] = 0.018,
		[11] = 0.006
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { 0.29, 0.425, 0 },
			["size"] = { 0.13, 0.145, 0.03 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 11,
			["cframe"] = { -0.312, 0.438, 0 },
			["size"] = { 0.06, 0.06, 0.124 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { 0.207, 0.425, 0 },
			["size"] = { 0.1, 0.076, 0.05 }
		}
	}
}
local v5 = {
	["name"] = "Twine",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 120,
	["triangles"] = 236,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1072, 0.3117, -0.0815 },
	["hi"] = { -0.0512, 0.5531, 0.0815 },
	["areas"] = {
		[12] = 0.069,
		[13] = 0.004
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { -0.081, 0.425, 0 },
			["size"] = { 0.05, 0.239, 0.175 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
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
	},
	{
		["name"] = "Mouth",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.54,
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
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.54,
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