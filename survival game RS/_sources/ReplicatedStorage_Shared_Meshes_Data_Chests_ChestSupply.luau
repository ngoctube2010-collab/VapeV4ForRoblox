local v1 = {
	["name"] = "ChestSupply",
	["group"] = "Chests",
	["class"] = "deployable",
	["triangles"] = 1418,
	["hash"] = "4ad64ec0fe9c5239",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"9A9A96",
		"D9D7CF",
		"ECEBE6",
		"3B3F44",
		"1E1F23",
		"141518",
		"25262B",
		"A86BE0",
		"7A45FF",
		"2A2C31",
		"4A4D54",
		"6B3FA0",
		"5A6068"
	},
	["joints"] = {
		{
			["name"] = "Hinge",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				2.86,
				2.08,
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
	["vertices"] = 448,
	["triangles"] = 694,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.354, 0, -2.3057 },
	["hi"] = { 3.354, 2.86, 2.3057 },
	["areas"] = {
		[1] = 7.571,
		[2] = 23.456,
		[3] = 22.676,
		[4] = 23.488,
		[5] = 45.747,
		[6] = 21.197,
		[7] = 33.687,
		[8] = 10.851,
		[10] = 0.058,
		[11] = 0.051,
		[12] = 0.721,
		[13] = 1.086
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 1.6, 0 },
			["size"] = { 6.24, 2.52, 4.16 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.17, -1.45 },
			["size"] = { 6.408, 0.34, 0.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.17, 1.45 },
			["size"] = { 6.408, 0.34, 0.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 0.46, 0 },
			["size"] = { 6.42, 0.28, 4.34 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 2.75, 0 },
			["size"] = { 6.36, 0.18, 4.28 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { -3.059, 1.57, -2.019 },
			["size"] = { 0.5, 2.5, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { -3.059, 1.57, 2.019 },
			["size"] = { 0.5, 2.5, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 3.059, 1.57, -2.019 },
			["size"] = { 0.5, 2.5, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 3.059, 1.57, 2.019 },
			["size"] = { 0.5, 2.5, 0.5 }
		}
	}
}
local v4 = {
	["name"] = "Lid",
	["joint"] = "Hinge",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 390,
	["triangles"] = 644,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.309, -0.16, -4.349 },
	["hi"] = { 3.309, 1.0715, 0.189 },
	["areas"] = {
		[1] = 0.73,
		[3] = 28.498,
		[4] = 1.162,
		[5] = 25.338,
		[7] = 25.472,
		[8] = 3.09,
		[13] = 1.033
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 0.1, -2.08 },
			["size"] = { 6.4, 0.2, 4.32 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.26, -2.08 },
			["size"] = { 6.2, 0.16, 4.12 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				0,
				0.446,
				-2.08,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 0.232, 0.68, 0.68 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 13,
			["cframe"] = { 0, 0.802, -2.08 },
			["size"] = { 0.14, 0.58, 0.58 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 13,
			["cframe"] = { 0, 0.05, -4.265 },
			["size"] = { 0.6, 0.42, 0.15 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { -3.059, 0.3, -4.099 },
			["size"] = { 0.5, 0.6, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { -3.059, 0.3, -0.061 },
			["size"] = { 0.5, 0.6, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 3.059, 0.3, -4.099 },
			["size"] = { 0.5, 0.6, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 3.059, 0.3, -0.061 },
			["size"] = { 0.5, 0.6, 0.5 }
		}
	}
}
local v5 = {
	["name"] = "Light",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 64,
	["triangles"] = 80,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.333, 0.74, -2.293 },
	["hi"] = { 3.333, 2.41, 2.293 },
	["areas"] = {
		[9] = 2.428
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { -3.059, 1.575, -2.281 },
			["size"] = { 0.13, 1.67, 0.024 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { -3.059, 1.575, 2.281 },
			["size"] = { 0.13, 1.67, 0.024 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { 3.059, 1.575, -2.281 },
			["size"] = { 0.13, 1.67, 0.024 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { 3.059, 1.575, 2.281 },
			["size"] = { 0.13, 1.67, 0.024 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["width"] = 6.708,
	["depth"] = 4.628,
	["box"] = 2.86,
	["height"] = 3.952,
	["floor"] = 1.2,
	["inner"] = nil,
	["body"] = nil,
	["lidAngle"] = 98,
	["glowY"] = 2.81,
	["glowSize"] = nil,
	["cableTop"] = 3.952,
	["skids"] = 0.34,
	["inner"] = { 5.76, 3.68 },
	["body"] = { 6.24, 4.16 },
	["glowSize"] = { 5.74, 0.06, 3.66 }
}
v1.sockets = {
	{
		["name"] = "Cable",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			3.952,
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
		["name"] = "Prompt",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			3.96,
			-0.624,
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
			1.2,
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