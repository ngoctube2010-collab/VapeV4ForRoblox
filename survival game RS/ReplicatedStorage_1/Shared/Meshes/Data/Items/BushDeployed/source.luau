local v1 = {
	["name"] = "BushDeployed",
	["group"] = "Items",
	["class"] = "deployable",
	["triangles"] = 1496,
	["hash"] = "bb6139d0da7bfc1e",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3F5B2C",
		"4F6E33",
		"62863A",
		"78A148",
		"5E4430"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Leaves",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 736,
	["triangles"] = 1416,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.2448, -0.4593, -3.2826 },
	["hi"] = { 3.2483, 5.8, 3.1871 },
	["areas"] = {
		89.28,
		84.239,
		160.091,
		151.666
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				2.2,
				0,
				0.9063,
				0,
				0.4226,
				0,
				1,
				0,
				-0.4226,
				0,
				0.9063
			},
			["size"] = { 3.6, 4.4, 3.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				1.187,
				2.4,
				0.996,
				0.766,
				0,
				0.6428,
				0,
				1,
				0,
				-0.6428,
				0,
				0.766
			},
			["size"] = { 2.9, 2.3, 2.7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.996,
				2.52,
				-1.187,
				-0.7431,
				0,
				0.6691,
				0,
				1,
				0,
				-0.6691,
				0,
				-0.7431
			},
			["size"] = { 2.9, 2.3, 2.7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-1.187,
				2.64,
				-0.996,
				-0.5592,
				0,
				-0.829,
				0,
				1,
				0,
				0.829,
				0,
				-0.5592
			},
			["size"] = { 2.9, 2.3, 2.7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.1,
				5.05,
				-0.05,
				0.9511,
				0,
				0.309,
				0,
				1,
				0,
				-0.309,
				0,
				0.9511
			},
			["size"] = { 2.3, 1.5, 2.1 }
		}
	}
}
local v4 = {
	["name"] = "Twig",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 80,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.2131, 2.9491, -1.6221 },
	["hi"] = { 3.3153, 6.2603, 1.8202 },
	["areas"] = {
		[5] = 1.977
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				1,
				5.9,
				0.6,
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
			["size"] = { 0.8, 0.14, 0.14 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				-0.85,
				5.65,
				-0.75,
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
			["size"] = { 0.7, 0.13, 0.13 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Base",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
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