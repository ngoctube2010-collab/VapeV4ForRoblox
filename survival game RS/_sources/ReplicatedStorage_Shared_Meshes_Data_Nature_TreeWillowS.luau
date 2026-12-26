local v1 = {
	["name"] = "TreeWillowS",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 860,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"E6E4DE",
		"F8FCE6",
		"D8E0C2",
		"B4BE9E"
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
	["lo"] = { -2.4703, -1.176, -2.2761 },
	["hi"] = { 2.7442, 10.9069, 2.5777 },
	["areas"] = { 88.789 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.119,
				4.621,
				0.274,
				0.9998,
				-0.0205,
				0,
				0.0205,
				0.9987,
				-0.0471,
				0.001,
				0.0471,
				0.9989
			},
			["size"] = { 1.357, 11.609, 1.357 }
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
	["lo"] = { -9.0211, 6.0447, -8.764 },
	["hi"] = { 9.2735, 14.5548, 8.2936 },
	["areas"] = {
		[2] = 328.594,
		[3] = 539.666,
		[4] = 68.271
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-1.938,
				10.686,
				-2.583,
				-0.4067,
				-0.0284,
				0.9131,
				-0.0548,
				0.9985,
				0.0067,
				-0.9119,
				-0.0473,
				-0.4076
			},
			["size"] = { 7.927, 2.587, 7.345 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-2.615,
				11.567,
				2.692,
				-0.7286,
				-0.0352,
				-0.6841,
				-0.0125,
				0.9992,
				-0.0381,
				0.6849,
				-0.0192,
				-0.7284
			},
			["size"] = { 8.23, 2.746, 6.896 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				3.072,
				10.802,
				1.493,
				0.9744,
				-0.0404,
				-0.2212,
				0.0292,
				0.9981,
				-0.0537,
				0.2229,
				0.0459,
				0.9738
			},
			["size"] = { 8.114, 2.684, 7.189 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.143,
				13.28,
				0.328,
				-0.8018,
				0.0653,
				0.594,
				0.0199,
				0.9964,
				-0.0826,
				-0.5973,
				-0.0544,
				-0.8002
			},
			["size"] = { 7.22, 1.92, 6.46 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-4.012,
				8.068,
				-5.96,
				-0.8521,
				0.2064,
				-0.4809,
				0,
				0.919,
				0.3944,
				0.5234,
				0.336,
				-0.7831
			},
			["size"] = { 5.8, 3.167, 2.28 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-6.154,
				9.272,
				4.792,
				0.5104,
				0.3632,
				-0.7794,
				0,
				0.9064,
				0.4224,
				0.8599,
				-0.2156,
				0.4627
			},
			["size"] = { 6.597, 2.393, 2.28 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				7.047,
				8.004,
				2.305,
				0.2001,
				-0.3929,
				0.8975,
				0,
				0.9161,
				0.401,
				-0.9798,
				-0.0802,
				0.1833
			},
			["size"] = { 6.41, 3.448, 2.28 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 14.58,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 0.815,
	["canopyBase"] = 5.97,
	["canopyRadius"] = 10.22,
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
			-0.0351,
			2.8,
			0.0806,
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
			14.5753,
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