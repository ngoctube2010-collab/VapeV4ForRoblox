local v1 = {
	["name"] = "BoulderL",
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
	["lo"] = { -5.4861, -2.3924, -6.7763 },
	["hi"] = { 4.7458, 5.6761, 5.2944 },
	["areas"] = {
		[1] = 320.454,
		[3] = 125.746,
		[4] = 53.902
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				1.9,
				0,
				0.9666,
				0.0111,
				0.256,
				-0.0077,
				0.9999,
				-0.014,
				-0.2561,
				0.0115,
				0.9666
			},
			["size"] = { 8, 7.4, 6.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-1.309,
				0.886,
				-3.693,
				-0.0244,
				-0.0036,
				0.9997,
				-0.3135,
				0.9496,
				-0.0042,
				-0.9493,
				-0.3135,
				-0.0243
			},
			["size"] = { 4.64, 5.373, 3.828 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-3.446,
				0.188,
				3.167,
				0.7327,
				-0.1224,
				0.6694,
				0.2122,
				0.9757,
				-0.0538,
				-0.6466,
				0.1815,
				0.7409
			},
			["size"] = { 2.72, 3.976, 2.448 }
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
	["lo"] = { -3.9881, 5.4847, -3.5119 },
	["hi"] = { 4.0743, 6.1183, 3.6019 },
	["areas"] = {
		[2] = 88.088
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0.043,
				5.802,
				0.045,
				0.9666,
				0.0111,
				0.256,
				-0.0077,
				0.9999,
				-0.014,
				-0.2561,
				0.0115,
				0.9666
			},
			["size"] = { 6.88, 0.504, 5.544 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 6.12,
	["radius"] = 7.46,
	["footRadius"] = 3.3,
	["sink"] = 1.8,
	["blocky"] = 1
}
v1.sockets = {
	{
		["name"] = "Hit",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			3.0594,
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
			6.1188,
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