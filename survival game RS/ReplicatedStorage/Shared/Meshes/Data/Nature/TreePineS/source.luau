local v1 = {
	["name"] = "TreePineS",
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
	["lo"] = { -1.0518, -1.7136, -1.0518 },
	["hi"] = { 1.0518, 21.504, 1.0518 },
	["areas"] = { 118.77 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.015,
				9.893,
				0.009,
				1,
				0.0013,
				0,
				-0.0013,
				1,
				-0.0008,
				0,
				0.0008,
				1
			},
			["size"] = { 1.305, 23.214, 1.305 }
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
	["lo"] = { -7.0697, 4.8866, -6.9797 },
	["hi"] = { 7.1611, 25, 7.0152 },
	["areas"] = {
		[2] = 548.219,
		[3] = 569.991,
		[4] = 399.42
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0.046,
				8.014,
				0.028,
				0.975,
				-0.0117,
				0.2221,
				0.0096,
				0.9999,
				0.0104,
				-0.2222,
				-0.008,
				0.975
			},
			["size"] = { 12, 6.029, 11.501 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.029,
				11.828,
				0.018,
				0.6385,
				-0.0233,
				0.7692,
				0.0717,
				0.997,
				-0.0293,
				-0.7662,
				0.0739,
				0.6383
			},
			["size"] = { 10.02, 5.698, 9.542 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.008,
				15.292,
				0.005,
				0.9719,
				-0.0312,
				0.2331,
				0.0364,
				0.9992,
				-0.0179,
				-0.2324,
				0.0259,
				0.9723
			},
			["size"] = { 8.04, 5.105, 7.575 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.007,
				18.234,
				0.004,
				0.6801,
				0.0051,
				0.7331,
				0.016,
				0.9996,
				-0.0218,
				-0.733,
				0.0265,
				0.6797
			},
			["size"] = { 6.06, 4.25, 5.82 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.023,
				20.48,
				0.014,
				0.9916,
				0.0281,
				0.1266,
				-0.025,
				0.9993,
				-0.0263,
				-0.1272,
				0.0229,
				0.9916
			},
			["size"] = { 4.08, 3.132, 4.023 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.03,
				22.99,
				0.019,
				0.8673,
				0,
				0.4978,
				0,
				1,
				0,
				-0.4978,
				0,
				0.8673
			},
			["size"] = { 2.4, 4.019, 2.4 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 25,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 0.932,
	["canopyBase"] = 4.88,
	["canopyRadius"] = 8.41,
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
			0.0195,
			2.8,
			0.0119,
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
			25,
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