local v1 = {
	["name"] = "TreePineM",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 700,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"FFEADC",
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
	["tint"] = "Trunk",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 28,
	["triangles"] = 52,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.4231, -2.3184, -1.4231 },
	["hi"] = { 1.4231, 29.2442, 1.4231 },
	["areas"] = { 217.775 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				13.461,
				0.003,
				1,
				0,
				0,
				0,
				1,
				-0.0002,
				0,
				0.0002,
				1
			},
			["size"] = { 1.769, 31.558, 1.769 }
		}
	}
}
local v4 = {
	["name"] = "Canopy",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 336,
	["triangles"] = 648,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -9.802, 6.3839, -10.4066 },
	["hi"] = { 9.8638, 34, 10.0691 },
	["areas"] = {
		[2] = 927.148,
		[3] = 1001.111,
		[4] = 714.598
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0.031,
				10.9,
				-0.169,
				0.4312,
				0.0125,
				0.9022,
				-0.0473,
				0.9988,
				0.0088,
				-0.901,
				-0.0465,
				0.4313
			},
			["size"] = { 15.6, 8.199, 14.407 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.024,
				16.086,
				-0.132,
				-0.3415,
				-0.0173,
				0.9397,
				-0.0564,
				0.9984,
				-0.0021,
				-0.9382,
				-0.0537,
				-0.3419
			},
			["size"] = { 13.026, 7.75, 12.688 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.002,
				20.798,
				-0.008,
				0.3424,
				-0.0006,
				0.9396,
				-0.0406,
				0.9991,
				0.0154,
				-0.9387,
				-0.0434,
				0.342
			},
			["size"] = { 10.452, 6.943, 10.386 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-0.007,
				24.798,
				0.039,
				-0.3927,
				-0.0025,
				0.9197,
				-0.0305,
				0.9995,
				-0.0103,
				-0.9191,
				-0.0321,
				-0.3926
			},
			["size"] = { 7.878, 5.78, 7.379 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-0.003,
				27.852,
				0.016,
				0.2601,
				0.0119,
				0.9655,
				-0.0053,
				0.9999,
				-0.0109,
				-0.9656,
				-0.0023,
				0.2601
			},
			["size"] = { 5.304, 4.259, 5.008 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-0.001,
				31.267,
				0.005,
				-0.0365,
				0,
				0.9993,
				0,
				1,
				0,
				-0.9993,
				0,
				-0.0365
			},
			["size"] = { 3.12, 5.466, 3.12 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 34,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 1.275,
	["canopyBase"] = 6.37,
	["canopyRadius"] = 10.93,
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
			0.0071,
			2.8,
			-0.0389,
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
			34,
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