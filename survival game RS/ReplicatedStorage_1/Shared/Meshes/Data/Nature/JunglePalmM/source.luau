local v1 = {
	["name"] = "JunglePalmM",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 432,
	["hash"] = "f00f3d9cc340773c",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"FFFFFF",
		"C8C2B8",
		"B3BFA0",
		"F6FBE6",
		"D6E0C2",
		"B9AE9C"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Trunk",
	["joint"] = nil,
	["tint"] = "Trunk",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 76,
	["triangles"] = 124,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.5918, -0.6448, -0.5918 },
	["hi"] = { 2.6683, 16.0912, 2.3814 },
	["areas"] = {
		[1] = 52.535,
		[2] = 8.293,
		[6] = 9.24
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.783,
				8.065,
				0.604,
				0.996,
				0.0893,
				0,
				-0.0891,
				0.9936,
				-0.0692,
				-0.0062,
				0.0689,
				0.9976
			},
			["size"] = { 0.794, 17.532, 0.794 }
		}
	}
}
local v4 = {
	["name"] = "Canopy",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 168,
	["triangles"] = 308,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.1607, 12.4869, -5.1291 },
	["hi"] = { 7.0255, 17.3931, 7.0559 },
	["areas"] = {
		[3] = 19.405,
		[4] = 79.779,
		[5] = 81.603
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				1.566,
				16.5,
				1.208,
				0.2689,
				0,
				0.9632,
				-0.0797,
				0.9966,
				0.0222,
				-0.9599,
				-0.0827,
				0.268
			},
			["size"] = { 1.92, 1.6, 1.92 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-0.915,
				15.35,
				2.345,
				-0.8149,
				-0.403,
				-0.4166,
				-0.4433,
				0.8964,
				0,
				0.3734,
				0.1847,
				-0.9091
			},
			["size"] = { 7.09, 0.3, 1.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				1.695,
				14.794,
				3.873,
				0.0392,
				0.028,
				-0.9988,
				-0.5812,
				0.8138,
				0,
				0.8128,
				0.5805,
				0.0482
			},
			["size"] = { 7.559, 0.3, 1.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				3.889,
				15.43,
				2.622,
				0.7739,
				0.3615,
				-0.52,
				-0.4232,
				0.906,
				0,
				0.4711,
				0.2201,
				0.8542
			},
			["size"] = { 7.003, 0.3, 1.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				3.796,
				15.135,
				0.109,
				0.7591,
				0.478,
				0.442,
				-0.5329,
				0.8462,
				0,
				-0.374,
				-0.2355,
				0.897
			},
			["size"] = { 6.874, 0.3, 1.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				1.467,
				15.065,
				-1.699,
				-0.0298,
				-0.0168,
				0.9994,
				-0.4901,
				0.8717,
				0,
				-0.8712,
				-0.4898,
				-0.0342
			},
			["size"] = { 7.672, 0.3, 1.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				-0.24,
				15.139,
				-1.246,
				-0.5276,
				-0.2704,
				0.8053,
				-0.4561,
				0.8899,
				0,
				-0.7167,
				-0.3673,
				-0.5928
			},
			["size"] = { 7.846, 0.3, 1.5 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 17.4,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 0.506,
	["canopyBase"] = 12.48,
	["canopyRadius"] = 7.98,
	["blocky"] = 1
}
v1.sockets = {
	{
		["name"] = "Cut",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.6,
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
		["name"] = "Hit",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0.0497,
			2.8,
			0.0384,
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
		["name"] = "Top",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			17.3951,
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