local v1 = {
	["name"] = "ChestVault",
	["group"] = "Chests",
	["class"] = "deployable",
	["triangles"] = 1292,
	["hash"] = "930ace9b2a821666",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"15161A",
		"2E3035",
		"3A3D43",
		"4A4E54",
		"111214",
		"0C0C0E",
		"6A7078",
		"E4E2DA",
		"1A1B1E",
		"3A3C42",
		"1A1A1E",
		"7340F0",
		"17181A",
		"FFB000"
	},
	["joints"] = {
		{
			["name"] = "Hinge",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				2.596,
				1.888,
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
}
local v2 = {}
local v3 = {
	["name"] = "Body",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 462,
	["triangles"] = 766,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.0444, 0, -2.0916 },
	["hi"] = { 3.0444, 2.596, 2.0916 },
	["areas"] = {
		6.725,
		21.363,
		21.293,
		27.911,
		41.838,
		17.086,
		2.13,
		27.334,
		0.188,
		0.164,
		1.294
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 1.298, 0 },
			["size"] = { 5.664, 2.596, 3.776 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.17, 0 },
			["size"] = { 5.864, 0.34, 3.976 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { -2.734, 1.288, -1.742 },
			["size"] = { 0.62, 2.576, 0.62 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { -2.734, 1.288, 1.742 },
			["size"] = { 0.62, 2.576, 0.62 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 2.734, 1.288, -1.742 },
			["size"] = { 0.62, 2.576, 0.62 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 2.734, 1.288, 1.742 },
			["size"] = { 0.62, 2.576, 0.62 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = {
				0,
				1.816,
				-1.983,
				0,
				0,
				-1,
				0,
				1,
				0,
				1,
				0,
				0
			},
			["size"] = { 0.13, 1.032, 1.032 }
		}
	}
}
local v4 = {
	["name"] = "Lid",
	["joint"] = "Hinge",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 292,
	["triangles"] = 438,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.0444, -0.16, -3.9864 },
	["hi"] = { 3.0444, 0.9892, 0.1644 },
	["areas"] = {
		[1] = 0.66,
		[3] = 29.322,
		[4] = 11.608,
		[5] = 20.824,
		[7] = 1.48,
		[8] = 18.519,
		[13] = 1.038,
		[14] = 0.314
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.12, -1.888 },
			["size"] = { 5.92, 0.24, 4.04 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.44, -1.888 },
			["size"] = { 5.68, 0.44, 3.84 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 0.814, -1.888 },
			["size"] = { 3, 0.348, 2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { -2.734, 0.41, -3.63 },
			["size"] = { 0.62, 0.78, 0.62 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { -2.734, 0.41, -0.146 },
			["size"] = { 0.62, 0.78, 0.62 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 2.734, 0.41, -3.63 },
			["size"] = { 0.62, 0.78, 0.62 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 2.734, 0.41, -0.146 },
			["size"] = { 0.62, 0.78, 0.62 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 0.05, -3.947 },
			["size"] = { 0.5, 0.42, 0.078 }
		}
	}
}
local v5 = {
	["name"] = "Light",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 50,
	["triangles"] = 88,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.7, 1.6127, -2.08 },
	["hi"] = { 1.7, 2.201, -1.8875 },
	["areas"] = {
		[12] = 0.549
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = {
				0,
				1.816,
				-2.074,
				0,
				0,
				-1,
				0,
				1,
				0,
				1,
				0,
				0
			},
			["size"] = { 0.012, 0.4, 0.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { -1.35, 2.166, -1.9 },
			["size"] = { 0.7, 0.07, 0.025 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 1.35, 2.166, -1.9 },
			["size"] = { 0.7, 0.07, 0.025 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["width"] = 6.0888,
	["depth"] = 4.2008,
	["box"] = 2.596,
	["height"] = 3.5872,
	["floor"] = 0.9,
	["inner"] = nil,
	["body"] = nil,
	["lidAngle"] = 98,
	["glowY"] = 2.546,
	["glowSize"] = nil,
	["inner"] = { 5.184, 3.296 },
	["body"] = { 5.664, 3.776 },
	["glowSize"] = { 5.164, 0.06, 3.276 }
}
v1.sockets = {
	{
		["name"] = "Prompt",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			3.696,
			-0.5664,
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
			0.9,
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