local v1 = {
	["name"] = "RuinWall",
	["group"] = "Sets",
	["class"] = "kit",
	["triangles"] = 1238,
	["hash"] = "5eddd7695b0cbfa7",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8C877C",
		"E4DFD4",
		"F4F1EA",
		"C2BBAD",
		"D2CCBF",
		"D0DDC0",
		"AFBE9F"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Masonry",
	["joint"] = nil,
	["tint"] = "Stone",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 752,
	["triangles"] = 992,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.97, 0, -0.9194 },
	["hi"] = { 6.97, 6.8884, 0.9217 },
	["areas"] = {
		211.071,
		34.82,
		53.986,
		67.034,
		35.398
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -4, 3.5, 0 },
			["size"] = { 6, 7, 1.8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 1.5, 2.5, 0 },
			["size"] = { 5, 5, 1.8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 5.5, 1.5, 0 },
			["size"] = { 3, 3, 1.8 }
		}
	}
}
local v4 = {
	["name"] = "Moss",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 92,
	["triangles"] = 162,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.8, 5.1, -1.05 },
	["hi"] = { -1.2, 7.19, 0.96 },
	["areas"] = {
		[6] = 24.241,
		[7] = 5.428
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { -4, 7.08, 0 },
			["size"] = { 5.6, 0.22, 1.92 }
		}
	}
}
local v5 = {
	["name"] = "Rubble",
	["joint"] = nil,
	["tint"] = "Stone",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 46,
	["triangles"] = 84,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { 4.4045, 0.1714, -2.167 },
	["hi"] = { 6.9769, 0.9875, 1.9539 },
	["areas"] = {
		[4] = 3.148,
		[5] = 4.379
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				6.2,
				0.6,
				-1.45,
				0.8576,
				0.1205,
				0.5,
				-0.1043,
				0.9927,
				-0.0604,
				-0.5036,
				-0.0003,
				0.8639
			},
			["size"] = { 1.4, 0.7, 0.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				5,
				0.55,
				1.4,
				0.9361,
				-0.0819,
				-0.342,
				0.1223,
				0.9876,
				0.0982,
				0.3297,
				-0.1338,
				0.9345
			},
			["size"] = { 1.1, 0.6, 0.8 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["sink"] = 0.4
}
v1.sockets = {}
return v1