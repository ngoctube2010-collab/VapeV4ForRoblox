local v1 = {
	["name"] = "SaltCrustL",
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
	["lo"] = { -5.1257, -2.5514, -4.9432 },
	["hi"] = { 5.4551, 2.8864, 6.2533 },
	["areas"] = {
		184.822,
		195.363,
		14.428,
		75.872
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				-0.45,
				0,
				0.8631,
				0.0306,
				0.5041,
				-0.0158,
				0.9993,
				-0.0335,
				-0.5048,
				0.021,
				0.863
			},
			["size"] = { 7.4, 3.9, 5.624 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.506,
				0.112,
				-2.689,
				0.9827,
				0.0861,
				0.1637,
				0,
				0.8851,
				-0.4654,
				-0.1849,
				0.4574,
				0.8698
			},
			["size"] = { 8.049, 5.023, 0.831 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-1.67,
				0.109,
				3.189,
				-0.8859,
				0.3018,
				0.3522,
				0,
				0.7593,
				-0.6507,
				-0.4639,
				-0.5765,
				-0.6727
			},
			["size"] = { 5.758, 5.017, 0.839 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				2.635,
				0.014,
				0.737,
				-0.2695,
				-0.6293,
				-0.729,
				0,
				0.757,
				-0.6535,
				0.963,
				-0.1761,
				-0.204
			},
			["size"] = { 7.875, 4.829, 0.658 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["height"] = 2.53,
	["radius"] = 4.71,
	["footRadius"] = 2.81,
	["sink"] = 2.4,
	["blocky"] = 1
}
v1.sockets = {
	{
		["name"] = "Hit",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.2641,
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
			2.5281,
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