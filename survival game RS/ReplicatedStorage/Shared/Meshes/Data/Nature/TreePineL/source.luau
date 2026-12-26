local v1 = {
	["name"] = "TreePineL",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 808,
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
	["lo"] = { -1.8473, -2.6, -1.8473 },
	["hi"] = { 1.8473, 37.8436, 1.8473 },
	["areas"] = { 361.305 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.006,
				17.62,
				0.056,
				1,
				0.0003,
				0,
				-0.0003,
				1,
				-0.0028,
				0,
				0.0028,
				1
			},
			["size"] = { 2.301, 40.44, 2.301 }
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
	["lo"] = { -12.5837, 8.3702, -13.0636 },
	["hi"] = { 12.5289, 44, 12.5514 },
	["areas"] = {
		[2] = 1390.243,
		[3] = 1852.257,
		[4] = 1307.81
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.027,
				13.361,
				-0.256,
				0.4436,
				-0.002,
				0.8962,
				-0.0296,
				0.9994,
				0.0169,
				-0.8958,
				-0.034,
				0.4432
			},
			["size"] = { 19.2, 9.121, 18.673 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-0.015,
				19.197,
				-0.137,
				-0.4469,
				-0.0083,
				0.8946,
				0.0186,
				0.9997,
				0.0186,
				-0.8944,
				0.0249,
				-0.4466
			},
			["size"] = { 16.666, 8.753, 16.109 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.001,
				24.662,
				0.005,
				0.4621,
				0.0227,
				0.8865,
				-0.0565,
				0.9984,
				0.0039,
				-0.885,
				-0.0519,
				0.4627
			},
			["size"] = { 14.131, 8.131, 13.849 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.016,
				29.59,
				0.151,
				-0.271,
				-0.0024,
				0.9626,
				0.0149,
				0.9999,
				0.0067,
				-0.9625,
				0.0162,
				-0.2709
			},
			["size"] = { 11.597, 7.254, 10.735 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.014,
				33.812,
				0.134,
				0.4961,
				0.0171,
				0.8681,
				-0.0661,
				0.9976,
				0.0181,
				-0.8657,
				-0.0664,
				0.4961
			},
			["size"] = { 9.062, 6.123, 8.406 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.012,
				37.161,
				0.116,
				-0.2969,
				0.0077,
				0.9549,
				0.0358,
				0.9994,
				0.003,
				-0.9542,
				0.035,
				-0.297
			},
			["size"] = { 6.528, 4.738, 6.224 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.012,
				40.96,
				0.112,
				0.0354,
				0,
				0.9994,
				0,
				1,
				0,
				-0.9994,
				0,
				0.0354
			},
			["size"] = { 3.84, 6.081, 3.84 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 44,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 1.676,
	["canopyBase"] = 8.36,
	["canopyRadius"] = 13.79,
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
			-0.0027,
			2.8,
			-0.0248,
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
			44,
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