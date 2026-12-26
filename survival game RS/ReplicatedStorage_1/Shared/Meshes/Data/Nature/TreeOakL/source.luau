local v1 = {
	["name"] = "TreeOakL",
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
	["lo"] = { -5.0511, -1.624, -4.1652 },
	["hi"] = { 5.6477, 15.0033, 6.5986 },
	["areas"] = { 170.105 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.16,
				7.92,
				0.032,
				0.9999,
				0.0167,
				0,
				-0.0167,
				0.9999,
				-0.0034,
				-0.0001,
				0.0034,
				1
			},
			["size"] = { 1.758, 19.09, 1.758 }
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
	["lo"] = { -11.6849, 10.8748, -10.7113 },
	["hi"] = { 12.2539, 22.623, 12.3499 },
	["areas"] = {
		[2] = 1428.178,
		[3] = 186.084,
		[4] = 351.032
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				5.944,
				15.061,
				-3.016,
				0.7329,
				-0.0594,
				0.6778,
				0.0638,
				0.9978,
				0.0185,
				-0.6774,
				0.0296,
				0.7351
			},
			["size"] = { 9.146, 5.056, 8.566 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				4.26,
				18.507,
				-1.15,
				0.297,
				-0.0443,
				0.9539,
				0.1115,
				0.9937,
				0.0114,
				-0.9483,
				0.103,
				0.3
			},
			["size"] = { 7.92, 4.481, 6.705 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				7.835,
				13.285,
				-6.36,
				0.9093,
				-0.0283,
				0.4152,
				0.0075,
				0.9986,
				0.0515,
				-0.4161,
				-0.0437,
				0.9083
			},
			["size"] = { 6.582, 4.49, 6.027 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-5.293,
				15.991,
				-4.271,
				0.9002,
				-0.0586,
				0.4316,
				0.1231,
				0.9847,
				-0.1232,
				-0.4178,
				0.164,
				0.8936
			},
			["size"] = { 9.643, 4.789, 9.272 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-1.938,
				19.495,
				-3.791,
				0.464,
				0.0239,
				0.8855,
				-0.1657,
				0.9843,
				0.0602,
				-0.8702,
				-0.1747,
				0.4607
			},
			["size"] = { 8.01, 4.646, 7.423 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-1.437,
				15.201,
				7.09,
				0.9902,
				-0.1133,
				-0.0815,
				0.1014,
				0.9854,
				-0.137,
				0.0958,
				0.1274,
				0.9872
			},
			["size"] = { 9.517, 5.419, 9.123 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-1.696,
				18.601,
				4.041,
				0.933,
				0.1093,
				0.3428,
				-0.0996,
				0.994,
				-0.0456,
				-0.3457,
				0.0084,
				0.9383
			},
			["size"] = { 8.231, 4.061, 7.745 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 22.67,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 1.106,
	["canopyBase"] = 10.86,
	["canopyRadius"] = 14.22,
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
			0.0252,
			2.8,
			0.0051,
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
			22.6682,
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