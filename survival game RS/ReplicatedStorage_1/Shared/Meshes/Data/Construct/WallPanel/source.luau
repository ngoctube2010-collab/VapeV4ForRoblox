local v1 = {
	["name"] = "WallPanel",
	["group"] = "Construct",
	["class"] = "kit",
	["triangles"] = 650,
	["hash"] = "4f7d018cf19a3fc0",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E8F8C",
		"5E5F5C",
		"7A7B78",
		"7D7C76",
		"ECEBE6",
		"17181A",
		"3B3F44",
		"565B62"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Panel",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 672,
	["triangles"] = 374,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -25, 14, -0.03 },
	["hi"] = { 25, 82, 8 },
	["areas"] = {
		[1] = 8306.009,
		[2] = 10.349,
		[3] = 41.589,
		[4] = 140.8,
		[5] = 7.04,
		[6] = 2.64,
		[8] = 1.6
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 48, 4 },
			["size"] = { 50, 68, 8 }
		}
	}
}
local v4 = {
	["name"] = "Pilaster",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 56,
	["triangles"] = 76,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -26.2, 14, -1.213 },
	["hi"] = { 23.8, 82, 0 },
	["areas"] = {
		[3] = 9.677,
		[4] = 551.858
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { -25, 48, -0.6 },
			["size"] = { 2.4, 68, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 42, -0.3 },
			["size"] = { 47.6, 1.2, 0.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 64, -0.3 },
			["size"] = { 47.6, 1.2, 0.6 }
		}
	}
}
local v5 = {
	["name"] = "Coping",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 116,
	["triangles"] = 200,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -25, 81.76, -1 },
	["hi"] = { 25, 84.06, 8 },
	["areas"] = {
		[7] = 1121.883,
		[8] = 44.336
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 83, 3.5 },
			["size"] = { 50, 2, 9 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.sockets = {}
return v1