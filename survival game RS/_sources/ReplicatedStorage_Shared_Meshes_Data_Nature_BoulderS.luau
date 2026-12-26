local v1 = {
	["name"] = "BoulderS",
	["group"] = "Nature",
	["class"] = "rock",
	["triangles"] = 132,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = { "A4A8AD", "D4DACB", "9A9FA4" },
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Stone",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 88,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.2348, -0.9218, -3.0234 },
	["hi"] = { 2.2348, 2.7118, 2.0074 },
	["areas"] = {
		[1] = 66.053,
		[3] = 29.071
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.895,
				0,
				0.9534,
				-0.0468,
				0.298,
				0.0532,
				0.9985,
				-0.0134,
				-0.297,
				0.0287,
				0.9545
			},
			["size"] = { 3.6, 3.41, 3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.193,
				0.482,
				-1.798,
				0.107,
				-0.0138,
				0.9942,
				-0.0138,
				0.9998,
				0.0153,
				-0.9942,
				-0.0154,
				0.1068
			},
			["size"] = { 2.232, 2.583, 1.86 }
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
	["lo"] = { -1.9371, 2.4497, -1.6071 },
	["hi"] = { 1.7657, 2.9947, 1.7121 },
	["areas"] = {
		[2] = 19.201
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.086,
				2.722,
				0.052,
				0.9534,
				-0.0468,
				0.298,
				0.0532,
				0.9985,
				-0.0134,
				-0.297,
				0.0287,
				0.9545
			},
			["size"] = { 3.096, 0.35, 2.52 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 3,
	["radius"] = 3.09,
	["footRadius"] = 1.5,
	["sink"] = 0.81,
	["blocky"] = 1
}
v1.sockets = {
	{
		["name"] = "Hit",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.4982,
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
			2.9963,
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