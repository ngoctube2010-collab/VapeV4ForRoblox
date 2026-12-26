local v1 = {
	["name"] = "CarWreck",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 718,
	["hash"] = "7d2b2b0aa5ac9024",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"6E8478",
		"56685E",
		"1C1E1D",
		"8A9A8C",
		"7A4B34",
		"5C3826",
		"36393D",
		"2A2A2C",
		"9A6244",
		"2F5E2E",
		"3E7A3A",
		"4E8A44",
		"37423C",
		"48564E",
		"7A3A30"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Body",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 152,
	["triangles"] = 130,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.5, 1, -2.118 },
	["hi"] = { 4.514, 5.812, 2.118 },
	["areas"] = {
		[1] = 181.102,
		[2] = 46.391,
		[3] = 12.584,
		[4] = 10.36,
		[5] = 15.116,
		[6] = 2.311,
		[7] = 0.098,
		[13] = 10.35,
		[14] = 4.76,
		[15] = 0.64
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 1.15, 3.4, 0 },
			["size"] = { 6.7, 4.8, 4.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -3.35, 2.1, 0 },
			["size"] = { 2.3, 2.2, 4.2 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-2.95,
				4.05,
				0,
				0,
				0,
				1,
				0,
				1,
				0,
				-1,
				0,
				0
			},
			["size"] = { 4.1, 1.7, 1.5 }
		}
	}
}
local v4 = {
	["name"] = "Running",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 372,
	["triangles"] = 588,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.8, 0.0261, -2.51 },
	["hi"] = { 4.745, 6.08, 2.51 },
	["areas"] = {
		[6] = 4.641,
		[7] = 50.19,
		[8] = 38.547,
		[9] = 12.881,
		[10] = 39.405,
		[11] = 15.636,
		[12] = 2.976
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 0.6, 0 },
			["size"] = { 8, 0.8, 3.4 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = {
				-3.1,
				0.95,
				0,
				0,
				0,
				-1,
				0,
				1,
				0,
				1,
				0,
				0
			},
			["size"] = { 4.4, 2, 2 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = {
				2.9,
				0.95,
				0,
				0,
				0,
				-1,
				0,
				1,
				0,
				1,
				0,
				0
			},
			["size"] = { 4.4, 2, 2 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["sink"] = 0.2
}
v1.sockets = {}
return v1