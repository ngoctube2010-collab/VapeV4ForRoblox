local v1 = {
	["name"] = "SaltCrustM",
	["group"] = "Nature",
	["class"] = "rock",
	["triangles"] = 192,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"E4DFD3",
		"EFEBE1",
		"F8F6F0",
		"D6D0C3"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Crust",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 128,
	["triangles"] = 192,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.8038, -1.8697, -3.9973 },
	["hi"] = { 3.4042, 2.329, 4.278 },
	["areas"] = {
		93.885,
		95.248,
		6.142,
		36.953
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				-0.33,
				0,
				0.1255,
				0.0013,
				0.9921,
				0.038,
				0.9993,
				-0.0062,
				-0.9914,
				0.0385,
				0.1254
			},
			["size"] = { 5.18, 2.86, 3.996 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-1.785,
				0.236,
				-0.771,
				0.3965,
				0.3978,
				0.8274,
				0,
				0.9013,
				-0.4333,
				-0.9181,
				0.1718,
				0.3573
			},
			["size"] = { 5.057, 3.991, 0.539 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				1.214,
				0.306,
				2.208,
				-0.8763,
				-0.2765,
				-0.3946,
				0,
				0.8189,
				-0.574,
				0.4818,
				-0.5029,
				-0.7176
			},
			["size"] = { 3.441, 4.133, 0.562 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0.713,
				0.192,
				-1.809,
				0.9303,
				-0.2319,
				-0.2841,
				0,
				0.7747,
				-0.6323,
				0.3668,
				0.5882,
				0.7208
			},
			["size"] = { 4.412, 3.904, 0.643 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["height"] = 2.16,
	["radius"] = 3.32,
	["footRadius"] = 2,
	["sink"] = 1.76,
	["blocky"] = 1
}
v1.sockets = {
	{
		["name"] = "Hit",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.0798,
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
		["name"] = "Top",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			2.1596,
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