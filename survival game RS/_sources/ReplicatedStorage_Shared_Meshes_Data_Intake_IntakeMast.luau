local v1 = {
	["name"] = "IntakeMast",
	["group"] = "Intake",
	["class"] = "structure",
	["triangles"] = 1626,
	["hash"] = "b62b131327b70b10",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E5F5C",
		"17181A",
		"FFB000",
		"4A4E54",
		"565B62",
		"3B3F44",
		"26292D",
		"4B4C4A",
		"D9DDE0",
		"A3A4A0"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Mast",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 28,
	["triangles"] = 48,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.5, 0, -1.5 },
	["hi"] = { 1.5, 38, 1.5 },
	["areas"] = {
		[1] = 31.081,
		[6] = 169.115
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.6, 0 },
			["size"] = { 3, 1.2, 3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 19.6, 0 },
			["size"] = { 1.2, 36.8, 1.2 }
		}
	}
}
local v4 = {
	["name"] = "Trim",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 404,
	["triangles"] = 644,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.506, 0.15, -1.506 },
	["hi"] = { 1.506, 35, 1.506 },
	["areas"] = {
		[2] = 12.597,
		[3] = 21.048,
		[4] = 12.713,
		[5] = 29.35,
		[6] = 1.906,
		[7] = 9.126,
		[8] = 6.734
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 2.7, 0 },
			["size"] = { 1.4, 3, 1.4 }
		}
	}
}
local v5 = {
	["name"] = "Head",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 516,
	["triangles"] = 934,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.16, 35.0533, -0.75 },
	["hi"] = { 3.16, 39.6, 0.75 },
	["areas"] = {
		[4] = 5.662,
		[5] = 16.274,
		[6] = 33.301,
		[9] = 5.032,
		[10] = 0.349
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 37, 0 },
			["size"] = { 6, 0.6, 0.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { -2.2, 36.1, 0 },
			["size"] = { 1.6, 1.2, 1 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 2.2, 36.1, 0 },
			["size"] = { 1.6, 1.2, 1 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 38.15, 0 },
			["size"] = { 1.5, 0.3, 1.5 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["height"] = 38
}
v1.sockets = {}
return v1