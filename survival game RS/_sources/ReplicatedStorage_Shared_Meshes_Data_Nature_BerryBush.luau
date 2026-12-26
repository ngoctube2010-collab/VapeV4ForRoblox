local v1 = {
	["name"] = "BerryBush",
	["group"] = "Nature",
	["class"] = "bush",
	["triangles"] = 276,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"F2F5EE",
		"CED6C8",
		"AAB4A2",
		"3E4E86",
		"2C3866",
		"6E7EA8"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Leaves",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 72,
	["triangles"] = 132,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.1639, -0.5619, -2.4211 },
	["hi"] = { 1.7699, 2.2509, 2.7879 },
	["areas"] = { 32.283, 21.776, 21.776 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				1.3,
				0,
				0.3756,
				-0.0392,
				0.9259,
				0.1076,
				0.9942,
				-0.0016,
				-0.9205,
				0.1003,
				0.3777
			},
			["size"] = { 2.9, 1.6, 2.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.815,
				0.5,
				-0.948,
				-0.3548,
				-0.0198,
				0.9347,
				-0.0782,
				0.9969,
				-0.0086,
				-0.9317,
				-0.0761,
				-0.3553
			},
			["size"] = { 2.3, 1.5, 2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.342,
				0.5,
				1.202,
				-0.4003,
				0.047,
				0.9152,
				0.2479,
				0.967,
				0.0588,
				-0.8822,
				0.2504,
				-0.3988
			},
			["size"] = { 2.3, 1.5, 2 }
		}
	}
}
local v4 = {
	["name"] = "Berries",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 144,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.4662, -0.0664, -2.565 },
	["hi"] = { 1.1304, 2.498, 2.8524 },
	["areas"] = {
		[4] = 3.11,
		[5] = 3.11,
		[6] = 3.11
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-0.036,
				2.215,
				0.092,
				0.3086,
				0,
				0.9512,
				0.4145,
				0.9001,
				-0.1345,
				-0.8561,
				0.4357,
				0.2777
			},
			["size"] = { 0.36, 0.36, 0.36 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0.584,
				1.617,
				-1.43,
				0.711,
				0,
				0.7031,
				0.1505,
				0.9768,
				-0.1522,
				-0.6869,
				0.214,
				0.6946
			},
			["size"] = { 0.36, 0.36, 0.36 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				-1.274,
				0.828,
				-2.163,
				0.9977,
				0,
				0.0684,
				0.0113,
				0.9862,
				-0.1654,
				-0.0674,
				0.1658,
				0.9838
			},
			["size"] = { 0.36, 0.36, 0.36 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 2.25,
	["blocky"] = 1
}
v1.sockets = {
	{
		["name"] = "Pick",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			2.6535,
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