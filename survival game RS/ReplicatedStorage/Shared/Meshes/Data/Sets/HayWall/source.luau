local v1 = {
	["name"] = "HayWall",
	["group"] = "Sets",
	["class"] = "kit",
	["triangles"] = 1212,
	["hash"] = "81271cec5a806230",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"D3B263",
		"BC9C50",
		"C2A257",
		"E4CF94",
		"EAD8A2",
		"6E5A3C",
		"DEC27C"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Bales",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 624,
	["triangles"] = 696,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -5.6454, 0, -1.3409 },
	["hi"] = { 5.671, 6.6, 1.3409 },
	["areas"] = {
		[1] = 117.921,
		[2] = 28.8,
		[3] = 4.9,
		[4] = 41.395,
		[5] = 4.262,
		[7] = 117.921
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -3.7, 1.1, 0 },
			["size"] = { 3.6, 2.2, 2.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				1.1,
				0.05,
				0.9986,
				0,
				0.0523,
				0,
				1,
				0,
				-0.0523,
				0,
				0.9986
			},
			["size"] = { 3.6, 2.2, 2.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				3.7,
				1.1,
				-0.05,
				0.9994,
				0,
				-0.0349,
				0,
				1,
				0,
				0.0349,
				0,
				0.9994
			},
			["size"] = { 3.6, 2.2, 2.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				-1.85,
				3.3,
				0,
				0.9976,
				0,
				-0.0698,
				0,
				1,
				0,
				0.0698,
				0,
				0.9976
			},
			["size"] = { 3.6, 2.2, 2.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				1.85,
				3.3,
				0.05,
				0.9994,
				0,
				0.0349,
				0,
				1,
				0,
				-0.0349,
				0,
				0.9994
			},
			["size"] = { 3.6, 2.2, 2.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				0,
				5.5,
				0,
				0.9962,
				0,
				0.0872,
				0,
				1,
				0,
				-0.0872,
				0,
				0.9962
			},
			["size"] = { 3.6, 2.2, 2.4 }
		}
	}
}
local v4 = {
	["name"] = "Twine",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 288,
	["triangles"] = 432,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.67, 0.125, -1.3281 },
	["hi"] = { 4.7129, 6.645, 1.3441 },
	["areas"] = {
		[6] = 28.092
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 0.3, 0 },
			["size"] = { 0.5, 0.6, 0.5 }
		}
	}
}
local v5 = {
	["name"] = "Loose",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 56,
	["triangles"] = 84,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.4021, 0.1703, -1.5428 },
	["hi"] = { 1.9819, 6.7225, 1.6032 },
	["areas"] = {
		[2] = 1.737,
		[7] = 2.678
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 6.63, 0 },
			["size"] = { 1, 0.06, 0.4 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["sink"] = 0.2
}
v1.sockets = {}
return v1