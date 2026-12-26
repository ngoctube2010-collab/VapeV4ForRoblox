local v1 = {
	["name"] = "ChestLandmark",
	["group"] = "Chests",
	["class"] = "deployable",
	["triangles"] = 1402,
	["hash"] = "c83fb3e82620f2ab",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3E2716",
		"7A4E2D",
		"70472A",
		"845634",
		"9A6A40",
		"2E1E12",
		"26180E",
		"5A3820",
		"3B3F44",
		"5A6068",
		"4C5157",
		"7C838B",
		"AE8A3C",
		"2A1E0C",
		"CBA652",
		"2A1A0E"
	},
	["joints"] = {
		{
			["name"] = "Hinge",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				2.166,
				1.596,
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
	["vertices"] = 488,
	["triangles"] = 826,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.494, 0, -1.7493 },
	["hi"] = { 2.494, 2.166, 1.696 },
	["areas"] = {
		5.161,
		8.901,
		12.875,
		10.636,
		2.005,
		31.349,
		12.54,
		12.805,
		13.089,
		1.198,
		0.134,
		0.117,
		1.685,
		0.042,
		0.016
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 1.083, 0 },
			["size"] = { 4.788, 2.166, 3.192 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 0.14, 0 },
			["size"] = { 4.988, 0.28, 3.392 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { 0, 2.031, 0 },
			["size"] = { 4.928, 0.21, 3.332 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { -1.5, 1.083, 0 },
			["size"] = { 0.36, 1.766, 3.292 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { 1.5, 1.083, 0 },
			["size"] = { 0.36, 1.766, 3.292 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 13,
			["cframe"] = { 0, 1.786, -1.676 },
			["size"] = { 0.74, 0.72, 0.1 }
		}
	}
}
local v4 = {
	["name"] = "Lid",
	["joint"] = "Hinge",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 354,
	["triangles"] = 576,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.474, -0.24, -3.352 },
	["hi"] = { 2.474, 1.061, 0.095 },
	["areas"] = {
		[1] = 0.555,
		[2] = 11.658,
		[3] = 11.658,
		[4] = 31.961,
		[6] = 14.808,
		[9] = 15.586,
		[10] = 3.371,
		[11] = 0.033,
		[12] = 0.029,
		[15] = 0.37,
		[16] = 34.618
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { 0, 0.1, -1.596 },
			["size"] = { 4.888, 0.2, 3.342 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.32, -1.596 },
			["size"] = { 4.788, 0.3, 3.202 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.731, -2.757 },
			["size"] = { 4.788, 0.521, 0.881 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0,
				0.731,
				-0.435,
				-1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				-1
			},
			["size"] = { 4.788, 0.521, 0.881 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.731, -1.596 },
			["size"] = { 4.788, 0.521, 1.44 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { -1.5, 1.026, -1.596 },
			["size"] = { 0.36, 0.07, 1.44 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { 1.5, 1.026, -1.596 },
			["size"] = { 0.36, 0.07, 1.44 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = { -2.294, 0.24, -3.107 },
			["size"] = { 0.36, 0.44, 0.36 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = { -2.294, 0.24, -0.085 },
			["size"] = { 0.36, 0.44, 0.36 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = { 2.294, 0.24, -3.107 },
			["size"] = { 0.36, 0.44, 0.36 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = { 2.294, 0.24, -0.085 },
			["size"] = { 0.36, 0.44, 0.36 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 15,
			["cframe"] = { 0, 0.02, -3.297 },
			["size"] = { 0.28, 0.4, 0.11 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["width"] = 4.988,
	["depth"] = 3.452,
	["box"] = 2.166,
	["height"] = 3.232,
	["floor"] = 0.7,
	["inner"] = nil,
	["body"] = nil,
	["lidAngle"] = 105,
	["glowY"] = 2.116,
	["glowSize"] = nil,
	["inner"] = { 4.428, 2.832 },
	["body"] = { 4.788, 3.192 },
	["glowSize"] = { 4.288, 0.06, 2.692 }
}
v1.sockets = {
	{
		["name"] = "Prompt",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			3.266,
			-0.4788,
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
			0.7,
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