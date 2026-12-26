local v1 = {
	["name"] = "ChestCache",
	["group"] = "Chests",
	["class"] = "deployable",
	["triangles"] = 1463,
	["hash"] = "47d7147d1de42257",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"20150C",
		"5A3C24",
		"523720",
		"65432A",
		"6A4A2E",
		"1C120A",
		"160E08",
		"25282C",
		"40454B",
		"363A3F",
		"666C73",
		"E0B13C",
		"5A3A0E",
		"4D9DE0",
		"2A1606",
		"FFD66B",
		"1A110A"
	},
	["joints"] = {
		{
			["name"] = "Hinge",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				2.1,
				1.5,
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
	["vertices"] = 467,
	["triangles"] = 767,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.45, 0, -1.7016 },
	["hi"] = { 2.45, 2.1, 1.65 },
	["areas"] = {
		[1] = 4.68,
		[2] = 8.077,
		[3] = 11.114,
		[4] = 9.595,
		[5] = 1.736,
		[6] = 28.01,
		[7] = 11.194,
		[8] = 33.964,
		[9] = 1.724,
		[10] = 0.264,
		[11] = 0.23,
		[12] = 6.703,
		[13] = 0.498,
		[15] = 0.018
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 1.05, 0 },
			["size"] = { 4.6, 2.1, 3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 0.15, 0 },
			["size"] = { 4.76, 0.3, 3.16 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 1.955, 0 },
			["size"] = { 4.76, 0.23, 3.16 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { -2.24, 1.04, -1.44 },
			["size"] = { 0.42, 2.08, 0.42 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { -2.24, 1.04, 1.44 },
			["size"] = { 0.42, 2.08, 0.42 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 2.24, 1.04, -1.44 },
			["size"] = { 0.42, 2.08, 0.42 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 2.24, 1.04, 1.44 },
			["size"] = { 0.42, 2.08, 0.42 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { -1.2, 1.05, 0 },
			["size"] = { 0.36, 1.7, 3.12 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 1.2, 1.05, 0 },
			["size"] = { 0.36, 1.7, 3.12 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 0, 1.54, -1.6 },
			["size"] = { 0.96, 1.08, 0.12 }
		}
	}
}
local v4 = {
	["name"] = "Lid",
	["joint"] = "Hinge",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 396,
	["triangles"] = 664,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.37, -0.22, -3.24 },
	["hi"] = { 2.37, 1.076, 0.09 },
	["areas"] = {
		[1] = 0.533,
		[2] = 13.624,
		[3] = 16.217,
		[4] = 9.205,
		[6] = 13.348,
		[8] = 6.428,
		[10] = 0.043,
		[11] = 0.038,
		[12] = 17.703,
		[16] = 1.151,
		[17] = 32.592
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 0, 0.1, -1.5 },
			["size"] = { 4.74, 0.2, 3.18 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.18, -1.5 },
			["size"] = { 4.46, 1.691, 1.691 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.476, -1.5 },
			["size"] = { 4.46, 0.592, 2.841 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { -1.2, 0.18, -1.5 },
			["size"] = { 0.36, 1.775, 1.775 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 1.2, 0.18, -1.5 },
			["size"] = { 0.36, 1.775, 1.775 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { -2.18, 0.26, -2.9 },
			["size"] = { 0.38, 0.52, 0.38 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { -2.18, 0.26, -0.1 },
			["size"] = { 0.38, 0.52, 0.38 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 2.18, 0.26, -2.9 },
			["size"] = { 0.38, 0.52, 0.38 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 2.18, 0.26, -0.1 },
			["size"] = { 0.38, 0.52, 0.38 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 16,
			["cframe"] = { 0, 0.03, -3.145 },
			["size"] = { 0.32, 0.4, 0.19 }
		}
	}
}
local v5 = {
	["name"] = "Gem",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 18,
	["triangles"] = 32,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.2078, 1.42, -1.795 },
	["hi"] = { 0.2078, 1.9, -1.69 },
	["areas"] = {
		[14] = 0.343
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 14,
			["cframe"] = { 0, 1.66, -1.715 },
			["size"] = { 0.34, 0.34, 0.11 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["width"] = 4.9,
	["depth"] = 3.45,
	["box"] = 2.1,
	["height"] = 3.18,
	["floor"] = 0.68,
	["inner"] = nil,
	["body"] = nil,
	["lidAngle"] = 100,
	["glowY"] = 2.05,
	["glowSize"] = nil,
	["inner"] = { 4.24, 2.64 },
	["body"] = { 4.6, 3 },
	["glowSize"] = { 4.1, 0.06, 2.5 }
}
v1.sockets = {
	{
		["name"] = "Prompt",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			3.2,
			-0.45,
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
			0.68,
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