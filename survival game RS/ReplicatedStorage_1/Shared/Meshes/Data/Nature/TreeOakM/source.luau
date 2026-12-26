local v1 = {
	["name"] = "TreeOakM",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 860,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"FFFFFF",
		"F6F8F2",
		"AFB8A6",
		"D3DACC"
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
	["vertices"] = 60,
	["triangles"] = 104,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -5.2883, -1.344, -2.1232 },
	["hi"] = { 5.1252, 12.1661, 4.6705 },
	["areas"] = { 114.021 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.012,
				6.588,
				-0.135,
				1,
				0.0015,
				0,
				-0.0015,
				0.9999,
				0.0171,
				0,
				-0.0171,
				0.9999
			},
			["size"] = { 1.455, 15.866, 1.455 }
		}
	}
}
local v4 = {
	["name"] = "Canopy",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 392,
	["triangles"] = 756,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -9.3878, 8.734, -6.7905 },
	["hi"] = { 9.8819, 17.9512, 10.9551 },
	["areas"] = {
		[2] = 875.639,
		[3] = 105.306,
		[4] = 189.686
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0.962,
				11.877,
				5.026,
				0.2985,
				-0.0023,
				-0.9544,
				0.131,
				0.9906,
				0.0386,
				0.9454,
				-0.1365,
				0.296
			},
			["size"] = { 7.969, 3.942, 7.251 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				1.264,
				14.604,
				2.789,
				0.6419,
				0.0079,
				-0.7668,
				0.0341,
				0.9987,
				0.0388,
				0.7661,
				-0.0511,
				0.6407
			},
			["size"] = { 6.456, 3.514, 6.069 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				2.722,
				10.473,
				7.873,
				-0.2558,
				-0.0205,
				-0.9665,
				-0.0703,
				0.9975,
				-0.0025,
				0.9642,
				0.0673,
				-0.2566
			},
			["size"] = { 5.029, 3.149, 4.803 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				5.461,
				12.942,
				-2.048,
				0.4037,
				0.0425,
				-0.9139,
				-0.209,
				0.9768,
				-0.0469,
				0.8907,
				0.2099,
				0.4032
			},
			["size"] = { 7.039, 3.809, 6.577 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				3.265,
				15.679,
				-2.19,
				0.7387,
				0.0537,
				-0.6719,
				-0.1075,
				0.9934,
				-0.0388,
				0.6654,
				0.1009,
				0.7396
			},
			["size"] = { 5.798, 3.79, 5.508 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-5.687,
				12.201,
				-1.408,
				-0.0965,
				0.002,
				-0.9953,
				0.0145,
				0.9999,
				0.0006,
				0.9952,
				-0.0143,
				-0.0965
			},
			["size"] = { 7.057, 3.756, 6.784 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-3.652,
				14.768,
				-0.632,
				0.2516,
				-0.0405,
				-0.967,
				0.1297,
				0.9915,
				-0.0078,
				0.9591,
				-0.1235,
				0.2547
			},
			["size"] = { 5.949, 3.407, 6.173 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 17.98,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 0.903,
	["canopyBase"] = 8.72,
	["canopyRadius"] = 11.85,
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
			0.0033,
			2.8,
			-0.0375,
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
			17.9805,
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