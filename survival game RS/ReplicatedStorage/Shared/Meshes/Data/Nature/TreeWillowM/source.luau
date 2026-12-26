local v1 = {
	["name"] = "TreeWillowM",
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
	["lo"] = { -3.5006, -1.456, -3.2616 },
	["hi"] = { 3.3649, 14.1538, 2.587 },
	["areas"] = { 140.153 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.075,
				6.021,
				0.381,
				0.9999,
				-0.0101,
				0,
				0.01,
				0.9987,
				-0.0509,
				0.0005,
				0.0509,
				0.9987
			},
			["size"] = { 1.677, 14.974, 1.677 }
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
	["lo"] = { -11.8055, 8.3755, -12.1023 },
	["hi"] = { 11.7875, 18.8627, 10.424 },
	["areas"] = {
		[2] = 532.697,
		[3] = 861.045,
		[4] = 123.705
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.329,
				14.012,
				-3.856,
				-0.4269,
				0,
				0.9043,
				-0.0128,
				0.9999,
				-0.0061,
				-0.9042,
				-0.0142,
				-0.4269
			},
			["size"] = { 10.832, 3.321, 8.51 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-3.838,
				14.371,
				2.607,
				-0.8898,
				0.0238,
				-0.4556,
				0.0023,
				0.9989,
				0.0476,
				0.4563,
				0.0413,
				-0.8889
			},
			["size"] = { 10.121, 3.196, 8.449 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				3.701,
				15.026,
				2.528,
				0.6385,
				0.0365,
				-0.7687,
				0.0001,
				0.9989,
				0.0475,
				0.7696,
				-0.0305,
				0.6378
			},
			["size"] = { 11.02, 3.584, 8.905 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.09,
				17.43,
				0.458,
				-0.658,
				-0.0195,
				0.7528,
				-0.0353,
				0.9994,
				-0.005,
				-0.7522,
				-0.0299,
				-0.6582
			},
			["size"] = { 9.12, 2.52, 8.16 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-1.904,
				10.698,
				-9.037,
				-0.9568,
				0.1186,
				-0.2656,
				0,
				0.913,
				0.4079,
				0.2909,
				0.3903,
				-0.8735
			},
			["size"] = { 8.001, 3.971, 2.88 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-8.561,
				11.28,
				4.423,
				0.3589,
				0.3509,
				-0.8649,
				0,
				0.9267,
				0.3759,
				0.9334,
				-0.1349,
				0.3326
			},
			["size"] = { 8.338, 3.624, 2.88 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				7.727,
				11.549,
				6.29,
				0.6828,
				-0.3532,
				0.6395,
				0,
				0.8754,
				0.4834,
				-0.7306,
				-0.3301,
				0.5977
			},
			["size"] = { 7.497, 4.088, 2.88 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 18.87,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 1.024,
	["canopyBase"] = 8.3,
	["canopyRadius"] = 12.97,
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
			-0.0141,
			2.8,
			0.0713,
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
			18.8707,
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