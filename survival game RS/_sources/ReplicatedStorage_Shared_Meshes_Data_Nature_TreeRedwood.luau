local v1 = {
	["name"] = "TreeRedwood",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 816,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8A4632",
		"A8B6AE",
		"CCD8D2",
		"EEF6F2"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Trunk",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 32,
	["triangles"] = 60,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.3658, -2.72, -3.3658 },
	["hi"] = { 3.3658, 64.81, 3.3658 },
	["areas"] = { 966.185 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.307,
				31.04,
				0.086,
				1,
				0.0091,
				0,
				-0.0091,
				1,
				-0.0026,
				0,
				0.0026,
				1
			},
			["size"] = { 3.726, 67.523, 3.726 }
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
	["lo"] = { -13.385, 28.6726, -13.2105 },
	["hi"] = { 13.0013, 72, 13.1026 },
	["areas"] = {
		[2] = 1431.928,
		[3] = 2051.96,
		[4] = 1588.336
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.192,
				33.612,
				-0.054,
				0.5825,
				0.0098,
				0.8128,
				-0.0059,
				1,
				-0.0079,
				-0.8128,
				-0.0002,
				0.5825
			},
			["size"] = { 19, 9.624, 18.937 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-0.073,
				40.255,
				-0.021,
				-0.0661,
				0.0004,
				0.9978,
				0.0015,
				1,
				-0.0003,
				-0.9978,
				0.0015,
				-0.0661
			},
			["size"] = { 16.796, 9.052, 15.183 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.171,
				46.487,
				0.048,
				0.6058,
				0.0232,
				0.7953,
				-0.0661,
				0.9976,
				0.0213,
				-0.7929,
				-0.0655,
				0.6059
			},
			["size"] = { 14.592, 8.48, 14.563 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.458,
				52.306,
				0.129,
				-0.0929,
				-0.0048,
				0.9957,
				-0.0972,
				0.9953,
				-0.0042,
				-0.9909,
				-0.0972,
				-0.0929
			},
			["size"] = { 12.388, 7.908, 11.457 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.555,
				57.713,
				0.156,
				0.6804,
				-0.0129,
				0.7327,
				0.0096,
				0.9999,
				0.0087,
				-0.7328,
				0.0011,
				0.6805
			},
			["size"] = { 10.184, 7.335, 9.924 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.597,
				62.709,
				0.168,
				-0.1176,
				0.0057,
				0.993,
				-0.0009,
				1,
				-0.0058,
				-0.9931,
				-0.0016,
				-0.1176
			},
			["size"] = { 7.98, 6.763, 7.803 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.615,
				68.098,
				0.173,
				0.3268,
				0,
				0.9451,
				0,
				1,
				0,
				-0.9451,
				0,
				0.3268
			},
			["size"] = { 4.94, 7.803, 4.94 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 72,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 2.787,
	["canopyBase"] = 28.67,
	["canopyRadius"] = 13.64,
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
			-0.0275,
			2.8,
			-0.0077,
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
			72,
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