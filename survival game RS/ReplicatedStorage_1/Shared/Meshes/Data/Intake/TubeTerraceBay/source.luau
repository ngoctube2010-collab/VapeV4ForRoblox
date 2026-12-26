local v1 = {
	["name"] = "TubeTerraceBay",
	["group"] = "Intake",
	["class"] = "structure",
	["triangles"] = 854,
	["hash"] = "163af3a7b54bc87d",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E5F5C",
		"8E8F8C",
		"4B4C4A",
		"26292D",
		"FFB000",
		"3B3F44",
		"565B62",
		"4A4E54"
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
	["vertices"] = 104,
	["triangles"] = 158,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -8, 0, -0.025 },
	["hi"] = { 8, 14.6, 1.2 },
	["areas"] = {
		503.92,
		256.839,
		1.519,
		0.568
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 7.3, 0.9 },
			["size"] = { 16, 14.6, 0.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 7.3, 0.3 },
			["size"] = { 15.2, 14.6, 0.6 }
		}
	}
}
local v4 = {
	["name"] = "Plinth",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 56,
	["triangles"] = 88,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -8.06, 0, -0.62 },
	["hi"] = { 8.06, 6.6, 0 },
	["areas"] = {
		[1] = 127.735,
		[3] = 3.463,
		[5] = 9.3,
		[6] = 10.11
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 3.3, -0.25 },
			["size"] = { 16, 6.6, 0.5 }
		}
	}
}
local v5 = {
	["name"] = "Coping",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 76,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -8.08, 14.6, -0.25 },
	["hi"] = { 8.08, 15.23, 1.45 },
	["areas"] = {
		[6] = 68.531,
		[7] = 17.123
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 14.9, 0.6 },
			["size"] = { 16, 0.6, 1.6 }
		}
	}
}
local v6 = {
	["name"] = "Frame",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 328,
	["triangles"] = 532,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -5.3, 0, -3.7 },
	["hi"] = { 5.3, 11.94, 0 },
	["areas"] = {
		[1] = 45.623,
		[3] = 3.326,
		[4] = 5.11,
		[6] = 100.21,
		[7] = 14.542,
		[8] = 14.926
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { -4.8, 5.97, -0.35 },
			["size"] = { 0.7, 11.94, 0.7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 4.8, 5.97, -0.35 },
			["size"] = { 0.7, 11.94, 0.7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 11.54, -0.4 },
			["size"] = { 10.3, 0.8, 0.8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 10.29, -1.95 },
			["size"] = { 1.6, 1.2, 3.5 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6})
v1.parts = v2
v1.meta = {
	["bay"] = 16,
	["ribWidth"] = 0.3,
	["ribHeight"] = 5.2
}
v1.sockets = {
	{
		["name"] = "RibL",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			-8,
			10,
			0.3,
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
		["name"] = "RibR",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			8,
			10,
			0.3,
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
		["name"] = "Tube",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-6.6,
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