local v1 = {
	["name"] = "CrateConstruct",
	["group"] = "Cards",
	["class"] = "deployable",
	["triangles"] = 1210,
	["hash"] = "5aa5f7d26b1eed3b",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"25262B",
		"111114",
		"ECEBE6",
		"4A4C54",
		"E4E2DA",
		"1A1A1E",
		"E5322D",
		"3E3F46",
		"2A2C31",
		"F8F7F3"
	},
	["joints"] = {
		{
			["name"] = "Hinge",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				1.2305,
				1.284,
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
}
local v2 = {}
local v3 = {
	["name"] = "Body",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 463,
	["triangles"] = 746,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.9221, 0, -1.4818 },
	["hi"] = { 1.9221, 1.2412, 1.3589 },
	["areas"] = {
		30.762,
		6.142,
		17.74,
		10.424,
		2.428,
		1.85,
		0.094,
		0.59
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.615, 0 },
			["size"] = { 3.531, 1.23, 2.408 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.15, 0 },
			["size"] = { 3.691, 0.3, 2.568 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 1.091, 0 },
			["size"] = { 3.691, 0.278, 2.568 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { -1.493, 0.332, -0.931 },
			["size"] = { 0.856, 0.663, 0.856 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { -1.493, 0.332, 0.931 },
			["size"] = { 0.856, 0.663, 0.856 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 1.493, 0.332, -0.931 },
			["size"] = { 0.856, 0.663, 0.856 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 1.493, 0.332, 0.931 },
			["size"] = { 0.856, 0.663, 0.856 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				0.774,
				-1.332,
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
			["size"] = { 0.182, 0.865, 0.865 }
		}
	}
}
local v4 = {
	["name"] = "Lid",
	["joint"] = "Hinge",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 288,
	["triangles"] = 464,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.9313, -0.107, -2.8088 },
	["hi"] = { 1.9313, 0.7627, 0.0856 },
	["areas"] = {
		[1] = 13.786,
		[3] = 10.577,
		[4] = 20.172,
		[5] = 0.602,
		[6] = 0.296,
		[8] = 0.094,
		[9] = 0.433,
		[10] = 1.113
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.118, -1.284 },
			["size"] = { 3.734, 0.235, 2.611 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.417, -1.284 },
			["size"] = { 3.531, 0.492, 2.45 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0.707,
				-1.284,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 0.106, 1.104, 1.104 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { -1.525, 0.325, -2.247 },
			["size"] = { 0.813, 0.642, 0.813 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { -1.525, 0.325, -0.321 },
			["size"] = { 0.813, 0.642, 0.813 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 1.525, 0.325, -2.247 },
			["size"] = { 0.813, 0.642, 0.813 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 1.525, 0.325, -0.321 },
			["size"] = { 0.813, 0.642, 0.813 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 0, -2.675 },
			["size"] = { 0.471, 0.214, 0.268 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["width"] = 3.8413,
	["depth"] = 2.7178,
	["box"] = 1.2305,
	["height"] = 1.9902,
	["floor"] = 0.6955,
	["inner"] = nil,
	["lockTop"] = 1.2091,
	["lockBottom"] = 0.3381,
	["scale"] = 1.07,
	["body"] = nil,
	["out"] = 0.0803,
	["inner"] = { 3.103, 1.9795 },
	["body"] = { 3.531, 2.4075 }
}
v1.sockets = {
	{
		["name"] = "Mouth",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.6955,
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
		["name"] = "Prompt",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			2.7499,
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