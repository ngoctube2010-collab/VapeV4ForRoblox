local v1 = {
	["name"] = "CourtPylon",
	["group"] = "Construct",
	["class"] = "kit",
	["triangles"] = 1318,
	["hash"] = "de141b5a8ceafef0",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E5F5C",
		"17181A",
		"E0A21A",
		"565B62",
		"6E6E6A",
		"3B3F44",
		"4E4F4C",
		"ECEBE6"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Base",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 168,
	["triangles"] = 208,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.015, -0.5, -2.015 },
	["hi"] = { 2.015, 0.58, 2.015 },
	["areas"] = {
		46.291,
		2.56,
		2.56,
		0.463,
		4.224
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, 0 },
			["size"] = { 4, 1, 4 }
		}
	}
}
local v4 = {
	["name"] = "Shaft",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 396,
	["triangles"] = 562,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.45, 0.5, -1.45 },
	["hi"] = { 1.45, 18.5, 1.485 },
	["areas"] = {
		[2] = 0.83,
		[4] = 25.971,
		[6] = 193.538,
		[7] = 2.496,
		[8] = 1.8
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 0.68, 0 },
			["size"] = { 2.9, 0.36, 2.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 9.5, 0 },
			["size"] = { 2.4, 18, 2.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 6, 1.255 },
			["size"] = { 1.5, 2.6, 0.1 }
		}
	}
}
local v5 = {
	["name"] = "Band",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 160,
	["triangles"] = 116,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.31, 11.74, -1.31 },
	["hi"] = { 1.31, 13.26, 1.31 },
	["areas"] = {
		[2] = 4.529,
		[8] = 25.257
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 12.5, 0 },
			["size"] = { 2.6, 1.2, 2.6 }
		}
	}
}
local v6 = {
	["name"] = "Head",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 244,
	["triangles"] = 432,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.5, 18.5, -1.5 },
	["hi"] = { 1.5, 20.36, 1.5 },
	["areas"] = {
		[4] = 6.314,
		[6] = 30.403
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 18.7, 0 },
			["size"] = { 3, 0.4, 3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 19.55, 0 },
			["size"] = { 1.94, 1.5, 1.94 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Beacon",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			19.5,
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
		["name"] = "Camera",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			16,
			-1.2,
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