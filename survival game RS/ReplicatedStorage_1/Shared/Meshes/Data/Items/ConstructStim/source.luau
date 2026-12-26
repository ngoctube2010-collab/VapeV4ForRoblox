local v1 = {
	["name"] = "ConstructStim",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 632,
	["hash"] = "b796b9cebfa29124",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3B3F44",
		"6E747B",
		"F2F0EA",
		"8E8D88",
		"E5322D",
		"CDD2D7",
		"FFC93A",
		"F5DE7A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Steel",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 124,
	["triangles"] = 240,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.172, 0.248, -0.535 },
	["hi"] = { 0.172, 0.592, 0.06 },
	["areas"] = { 0.385, 0.035 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.42,
				0.005,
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
			["size"] = { 0.11, 0.18, 0.18 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.42,
				-0.035,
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
			["size"] = { 0.07, 0.34, 0.34 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.42,
				-0.477,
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
			["size"] = { 0.115, 0.22, 0.22 }
		}
	}
}
local v4 = {
	["name"] = "Body",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 150,
	["triangles"] = 288,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.172, 0.248, -0.425 },
	["hi"] = { 0.172, 0.592, -0.07 },
	["areas"] = {
		[3] = 0.461,
		[4] = 0.181,
		[5] = 0.248
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0.42,
				-0.215,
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
			["size"] = { 0.29, 0.33, 0.33 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				0.42,
				-0.39,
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
			["size"] = { 0.07, 0.344, 0.344 }
		}
	}
}
local v5 = {
	["name"] = "Needle",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 18,
	["triangles"] = 32,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.02, 0.4, -0.655 },
	["hi"] = { 0.02, 0.44, -0.53 },
	["areas"] = {
		[6] = 0.014
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				0.42,
				-0.59,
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
			["size"] = { 0.12, 0.044, 0.044 }
		}
	}
}
local v6 = {
	["name"] = "Window",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 40,
	["triangles"] = 72,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.055, 0.555, -0.31 },
	["hi"] = { 0.055, 0.5945, -0.07 },
	["areas"] = {
		[7] = 0.043,
		[8] = 0.059
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 0.58, -0.19 },
			["size"] = { 0.11, 0.05, 0.2 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Grip",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			-1,
			-1,
			0,
			0
		}
	},
	{
		["name"] = "Support",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.42,
			-0.6,
			0,
			1,
			0,
			0,
			0,
			-1,
			-1,
			0,
			0
		}
	}
}
return v1