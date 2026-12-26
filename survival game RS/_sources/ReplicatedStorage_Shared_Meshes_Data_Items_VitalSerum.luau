local v1 = {
	["name"] = "VitalSerum",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 824,
	["hash"] = "6a3209525859092a",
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
		"9FD8E0",
		"CFE6EE"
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
	["vertices"] = 174,
	["triangles"] = 336,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.152, 0.268, -0.715 },
	["hi"] = { 0.152, 0.572, 0.05 },
	["areas"] = { 0.324, 0.025 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.42,
				0.01,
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
			["size"] = { 0.1, 0.14, 0.14 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.42,
				-0.08,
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
			["size"] = { 0.08, 0.3, 0.3 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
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
			["size"] = { 0.08, 0.16, 0.16 }
		}
	}
}
local v4 = {
	["name"] = "Body",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 200,
	["triangles"] = 384,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.152, 0.268, -0.625 },
	["hi"] = { 0.152, 0.572, -0.11 },
	["areas"] = {
		[3] = 0.461,
		[4] = 0.23,
		[5] = 0.204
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
				-0.33,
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
			["size"] = { 0.46, 0.26, 0.26 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				0.42,
				-0.48,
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
			["size"] = { 0.07, 0.3, 0.3 }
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
	["lo"] = { -0.022, 0.398, -0.93 },
	["hi"] = { 0.022, 0.442, -0.7 },
	["areas"] = {
		[6] = 0.029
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
				-0.77,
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
			["size"] = { 0.3, 0.05, 0.05 }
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
	["lo"] = { -0.05, 0.523, -0.46 },
	["hi"] = { 0.05, 0.5625, -0.16 },
	["areas"] = {
		[7] = 0.05,
		[8] = 0.067
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 0.545, -0.3 },
			["size"] = { 0.1, 0.05, 0.22 }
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
			-0.84,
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