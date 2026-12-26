local v1 = {
	["name"] = "CardChest",
	["group"] = "Cards",
	["class"] = "deployable",
	["triangles"] = 1991,
	["hash"] = "3d99369fd4a28d9c",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7A4E2B",
		"2A1A0E",
		"E8B53A",
		"F2C04A",
		"2E1458",
		"4F9BEA",
		"FFB21F",
		"A35BE6",
		"2A1208",
		"F2C44E",
		"FFF3C4",
		"22104A",
		"6744C6",
		"3A1A6E",
		"B47CFF",
		"FFD66B",
		"4A2A8A",
		"FFFFFF"
	},
	["joints"] = {
		{
			["name"] = "Hinge",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				1.4,
				1.46,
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
	["vertices"] = 433,
	["triangles"] = 725,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.2174, 0, -1.655 },
	["hi"] = { 2.2174, 1.4, 1.55 },
	["areas"] = {
		[1] = 39.989,
		[2] = 8.339,
		[3] = 33.656,
		[4] = 3.679,
		[5] = 0.466,
		[9] = 0.026,
		[10] = 0.386,
		[11] = 0.333
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.7, 0 },
			["size"] = { 4.05, 1.4, 2.75 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.17, 0 },
			["size"] = { 4.22, 0.34, 2.92 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 1.24, 0 },
			["size"] = { 4.22, 0.32, 2.92 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -1.78, 0.344, -1.13 },
			["size"] = { 0.84, 0.689, 0.84 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -1.78, 0.344, 1.13 },
			["size"] = { 0.84, 0.689, 0.84 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 1.78, 0.344, -1.13 },
			["size"] = { 0.84, 0.689, 0.84 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 1.78, 0.344, 1.13 },
			["size"] = { 0.84, 0.689, 0.84 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -1.2, 0.71, -1.422 },
			["size"] = { 0.42, 0.74, 0.094 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 1.2, 0.71, -1.422 },
			["size"] = { 0.42, 0.74, 0.094 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.82, -1.515 },
			["size"] = { 1.08, 1.14, 0.19 }
		}
	}
}
local v4 = {
	["name"] = "Lid",
	["joint"] = "Hinge",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 648,
	["triangles"] = 1098,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.2, -0.19, -3.18 },
	["hi"] = { 2.2, 2.0209, 0.09 },
	["areas"] = {
		[3] = 49.22,
		[10] = 0.228,
		[11] = 0.197,
		[12] = 32.385,
		[13] = 43.079,
		[14] = 0.196,
		[15] = 0.097,
		[16] = 0.597,
		[17] = 11.2
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.13, -1.46 },
			["size"] = { 4.26, 0.26, 2.96 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 13,
			["cframe"] = { 0, 0.24, -1.46 },
			["size"] = { 4.01, 2.621, 2.621 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -1.89, 0.24, -1.46 },
			["size"] = { 0.21, 2.772, 2.772 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 1.89, 0.24, -1.46 },
			["size"] = { 0.21, 2.772, 2.772 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -1.2, 0.24, -1.46 },
			["size"] = { 0.42, 2.747, 2.747 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.24, -1.46 },
			["size"] = { 0.42, 2.747, 2.747 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 1.2, 0.24, -1.46 },
			["size"] = { 0.42, 2.747, 2.747 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				1.389,
				-1.942,
				0,
				0,
				1,
				0.4226,
				0.9063,
				0,
				-0.9063,
				0.4226,
				0
			},
			["size"] = { 0.51, 1.209, 1.209 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -1.814, 0.264, -2.624 },
			["size"] = { 0.773, 0.52, 0.773 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -1.814, 0.264, -0.296 },
			["size"] = { 0.773, 0.52, 0.773 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 1.814, 0.264, -2.624 },
			["size"] = { 0.773, 0.52, 0.773 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 1.814, 0.264, -0.296 },
			["size"] = { 0.773, 0.52, 0.773 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 16,
			["cframe"] = { 0, 0.02, -3.035 },
			["size"] = { 0.38, 0.42, 0.29 }
		}
	}
}
local v5 = {
	["name"] = "Gem",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 60,
	["triangles"] = 108,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.3939, 0.7545, -1.803 },
	["hi"] = { 0.3939, 1.1055, -1.655 },
	["areas"] = {
		[6] = 0.123,
		[7] = 0.123,
		[8] = 0.274
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 0.93, -1.7 },
			["size"] = { 0.7, 0.3, 0.1 }
		}
	}
}
local v6 = {
	["name"] = "Lining",
	["joint"] = "Hinge",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 60,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.72, -0.064, -2.53 },
	["hi"] = { 1.72, -0.006, -0.39 },
	["areas"] = {
		[18] = 6.957
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 18,
			["cframe"] = { 0, -0.024, -1.46 },
			["size"] = { 3.55, 0.05, 2.25 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6})
v1.parts = v2
v1.meta = {
	["width"] = 4.4,
	["depth"] = 3.1,
	["box"] = 1.4,
	["height"] = 3.4589,
	["floor"] = 0.78,
	["inner"] = nil,
	["lockTop"] = 1.39,
	["lockBottom"] = 0.25,
	["scale"] = 1,
	["body"] = nil,
	["out"] = 0.085,
	["crestTop"] = 3.4589,
	["inner"] = { 3.61, 2.31 },
	["body"] = { 4.05, 2.75 }
}
v1.sockets = {
	{
		["name"] = "Mouth",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.78,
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
			4.2589,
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