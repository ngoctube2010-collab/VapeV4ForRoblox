local v1 = {
	["name"] = "WreckedCart",
	["group"] = "Monuments",
	["class"] = "ruin",
	["triangles"] = 1680,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7A5A3E",
		"6E5038",
		"57402C",
		"7D746A",
		"958B7E",
		"5A4330",
		"615950",
		"44474C",
		"7A4B34",
		"A09372",
		"C2B596",
		"8A7558",
		"6E5C46",
		"B39A5E",
		"5B5F64"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Bed",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 184,
	["triangles"] = 276,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.5266, -0.034, -2.45 },
	["hi"] = { 2.5327, 3.4144, 3.05 },
	["areas"] = {
		59.488,
		51.396,
		85.853,
		12.42,
		10.429,
		18.169,
		12.522,
		6.772
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-1.991,
				1.719,
				0.3,
				0.9703,
				-0.2419,
				0,
				0.2419,
				0.9703,
				0,
				0,
				0,
				1
			},
			["size"] = { 9, 1.3, 4.4 }
		}
	}
}
local v4 = {
	["name"] = "Wheels",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 480,
	["triangles"] = 824,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.779, -0.09, -2.54 },
	["hi"] = { 2.9096, 3.1596, 4.959 },
	["areas"] = {
		[3] = 19.13,
		[8] = 25.25,
		[9] = 6.122
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				1.35,
				1.6,
				-2.28,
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
			["size"] = { 0.4, 3.1, 3.1 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				1.35,
				1.6,
				2.88,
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
			["size"] = { 0.4, 3.1, 3.1 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-5.5,
				0.17,
				3.68,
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
			["size"] = { 0.34, 2.6, 2.6 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-1.6,
				1.17,
				3.3,
				0,
				-0.0698,
				0.9976,
				-0.4226,
				0.9041,
				0.0632,
				-0.9063,
				-0.4216,
				-0.0295
			},
			["size"] = { 0.4, 2.6, 2.6 }
		}
	}
}
local v5 = {
	["name"] = "Cover",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 156,
	["triangles"] = 256,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.3784, -0.3433, -2.572 },
	["hi"] = { 1.9164, 5.5477, 2.6679 },
	["areas"] = {
		[2] = 8.892,
		[10] = 26.561,
		[11] = 17.635
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 11,
			["cframe"] = {
				0.035,
				4.963,
				0.3,
				0.9703,
				-0.2419,
				0,
				0.2419,
				0.9703,
				0,
				0,
				0,
				1
			},
			["size"] = { 2.7, 0.12, 2 }
		}
	}
}
local v6 = {
	["name"] = "Spill",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 194,
	["triangles"] = 324,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -7.2184, -0.056, -3.108 },
	["hi"] = { -1.4071, 1.6989, 4.9929 },
	["areas"] = {
		[1] = 2.601,
		[2] = 2.599,
		[4] = 2.6,
		[6] = 5.391,
		[7] = 3.644,
		[9] = 1.224,
		[12] = 5.846,
		[13] = 3.511,
		[14] = 4.713,
		[15] = 0.731
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { -5.15, 0.4, -2.6 },
			["size"] = { 1.7, 0.8, 1 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Loot1",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			-2,
			0,
			-4.2,
			0.9801,
			0,
			0.1987,
			0,
			1,
			0,
			-0.1987,
			0,
			0.9801
		}
	},
	{
		["name"] = "Loot2",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			4.6,
			0,
			3.8,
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