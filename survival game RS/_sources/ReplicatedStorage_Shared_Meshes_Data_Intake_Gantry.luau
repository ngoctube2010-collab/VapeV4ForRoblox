local v1 = {
	["name"] = "Gantry",
	["group"] = "Intake",
	["class"] = "structure",
	["triangles"] = 2300,
	["hash"] = "050073f6dae9b444",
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
		"4B4C4A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Legs",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 344,
	["triangles"] = 512,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -28, 0, -1.8 },
	["hi"] = { 28, 40, 1.8 },
	["areas"] = {
		[1] = 72.808,
		[5] = 318.007,
		[6] = 749.805,
		[7] = 38.099
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -26.2, 0.4, 0 },
			["size"] = { 3.6, 0.8, 3.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { -26.2, 20.4, 0 },
			["size"] = { 2.4, 39.2, 2.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 26.2, 0.4, 0 },
			["size"] = { 3.6, 0.8, 3.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 26.2, 20.4, 0 },
			["size"] = { 2.4, 39.2, 2.4 }
		}
	}
}
local v4 = {
	["name"] = "Header",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 288,
	["triangles"] = 524,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -27.65, 37.5, -1.3 },
	["hi"] = { 27.65, 40.1, 1.34 },
	["areas"] = {
		[5] = 43.577,
		[6] = 521.4,
		[7] = 16.327
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 38.8, 0 },
			["size"] = { 55, 2.4, 2.4 }
		}
	}
}
local v5 = {
	["name"] = "Back",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 232,
	["triangles"] = 412,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -25, 12, -0.04 },
	["hi"] = { 25, 36, 0.88 },
	["areas"] = {
		[3] = 24.016,
		[4] = 2474.797,
		[6] = 270.123,
		[8] = 22.864
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 24, 0.3 },
			["size"] = { 50, 24, 0.6 }
		}
	}
}
local v6 = {
	["name"] = "Trim",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 624,
	["triangles"] = 852,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -28.006, 0.15, -1.806 },
	["hi"] = { 28.006, 39.73, 1.806 },
	["areas"] = {
		[2] = 6.84,
		[3] = 55.059,
		[4] = 40.96,
		[5] = 7.546,
		[6] = 17.719
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -26.2, 2.2, 0 },
			["size"] = { 2.5, 1.2, 2.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 26.2, 2.2, 0 },
			["size"] = { 2.5, 1.2, 2.5 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6})
v1.parts = v2
v1.meta = {
	["height"] = 40
}
v1.sockets = {}
return v1