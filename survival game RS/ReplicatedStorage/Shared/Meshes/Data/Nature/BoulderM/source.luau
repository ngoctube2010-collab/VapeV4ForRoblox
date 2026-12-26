local v1 = {
	["name"] = "BoulderM",
	["group"] = "Nature",
	["class"] = "rock",
	["triangles"] = 176,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"A4A8AD",
		"D4DACB",
		"9A9FA4",
		"90959B"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Stone",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 72,
	["triangles"] = 132,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.7046, -1.4561, -4.566 },
	["hi"] = { 3.7046, 4.1417, 4.6913 },
	["areas"] = {
		[1] = 157.962,
		[3] = 65.724,
		[4] = 26.304
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				1.37,
				0,
				0.8069,
				-0.0398,
				0.5894,
				0.0289,
				0.9992,
				0.028,
				-0.59,
				-0.0055,
				0.8074
			},
			["size"] = { 5.6, 5.26, 4.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-1.547,
				0.69,
				-2.307,
				-0.4829,
				0.0484,
				0.8743,
				-0.0403,
				0.9962,
				-0.0775,
				-0.8747,
				-0.0726,
				-0.4791
			},
			["size"] = { 3.36, 3.9, 2.76 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-0.515,
				0.132,
				3.235,
				0.8498,
				0.0168,
				0.5269,
				0.0861,
				0.9817,
				-0.1701,
				-0.52,
				0.1899,
				0.8328
			},
			["size"] = { 1.904, 2.783, 1.714 }
		}
	}
}
local v4 = {
	["name"] = "Moss",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 24,
	["triangles"] = 44,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.1838, 3.8257, -2.9827 },
	["hi"] = { 2.964, 4.4298, 2.9522 },
	["areas"] = {
		[2] = 42.963
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.11,
				4.128,
				-0.015,
				0.8069,
				-0.0398,
				0.5894,
				0.0289,
				0.9992,
				0.028,
				-0.59,
				-0.0055,
				0.8074
			},
			["size"] = { 4.816, 0.36, 3.864 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 4.43,
	["radius"] = 4.78,
	["footRadius"] = 2.3,
	["sink"] = 1.26,
	["blocky"] = 1
}
v1.sockets = {
	{
		["name"] = "Hit",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			2.2156,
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
			4.4312,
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