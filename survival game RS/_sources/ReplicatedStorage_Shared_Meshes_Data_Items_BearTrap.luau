local v1 = {
	["name"] = "BearTrap",
	["group"] = "Items",
	["class"] = "deployable",
	["triangles"] = 1354,
	["hash"] = "c4644a4b7bf54d40",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"332F2C",
		"6A4232",
		"4A4440",
		"6E6862",
		"5A524A",
		"5C3826",
		"9A948C"
	},
	["joints"] = {
		{
			["name"] = "JawA",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				-0.9,
				0.06,
				-0.25,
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
			["name"] = "JawB",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				-0.9,
				0.06,
				0.25,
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
	["name"] = "Plate",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 531,
	["triangles"] = 970,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.3356, -0.42, -0.295 },
	["hi"] = { 0.4185, 0.2347, 0.9162 },
	["areas"] = {
		1.995,
		0.022,
		1.518,
		0.738,
		0.474,
		0.111
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -0.9, 0, 0 },
			["size"] = { 1.7, 0.12, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0.05, 0.02, 0 },
			["size"] = { 0.4, 0.1, 0.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -1.85, 0.02, 0 },
			["size"] = { 0.4, 0.1, 0.2 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				-0.9,
				0.085,
				0,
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
			["size"] = { 0.05, 0.55, 0.55 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-1.95,
				-0.02,
				0.45,
				0.8192,
				0,
				-0.5736,
				0,
				1,
				0,
				0.5736,
				0,
				0.8192
			},
			["size"] = { 0.12, 0.08, 0.8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -2.2, -0.12, 0.78 },
			["size"] = { 0.14, 0.45, 0.14 }
		}
	}
}
local v4 = {
	["name"] = "JawA",
	["joint"] = "JawA",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 122,
	["triangles"] = 196,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.77, -0.07, -0.645 },
	["hi"] = { 0.77, 0.2, 0.0601 },
	["areas"] = {
		[1] = 0.159,
		[2] = 0.033,
		[3] = 1.148,
		[4] = 0.283,
		[7] = 0.066
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0, -0.6 },
			["size"] = { 1.5, 0.1, 0.1 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -0.7, 0, -0.3 },
			["size"] = { 0.1, 0.1, 0.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0.7, 0, -0.3 },
			["size"] = { 0.1, 0.1, 0.6 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { -0.45, 0.08, -0.6 },
			["size"] = { 0.08, 0.16, 0.1 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { -0.15, 0.08, -0.6 },
			["size"] = { 0.08, 0.16, 0.1 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0.15, 0.08, -0.6 },
			["size"] = { 0.08, 0.16, 0.1 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0.45, 0.08, -0.6 },
			["size"] = { 0.08, 0.16, 0.1 }
		}
	}
}
local v5 = {
	["name"] = "JawB",
	["joint"] = "JawB",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 116,
	["triangles"] = 188,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.77, -0.07, -0.0601 },
	["hi"] = { 0.77, 0.2, 0.645 },
	["areas"] = {
		[1] = 0.159,
		[2] = 0.033,
		[3] = 1.148,
		[4] = 0.242,
		[7] = 0.056
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0, 0.6 },
			["size"] = { 1.5, 0.1, 0.1 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -0.7, 0, 0.3 },
			["size"] = { 0.1, 0.1, 0.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0.7, 0, 0.3 },
			["size"] = { 0.1, 0.1, 0.6 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-0.45,
				0.08,
				0.6,
				-1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				-1
			},
			["size"] = { 0.08, 0.16, 0.1 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-0.15,
				0.08,
				0.6,
				-1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				-1
			},
			["size"] = { 0.08, 0.16, 0.1 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.15,
				0.08,
				0.6,
				-1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				-1
			},
			["size"] = { 0.08, 0.16, 0.1 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.45,
				0.08,
				0.6,
				-1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				-1
			},
			["size"] = { 0.08, 0.16, 0.1 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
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
		["name"] = "Support",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			-1.85,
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
	},
	{
		["name"] = "Base",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			-0.9,
			-0.06,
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
		["name"] = "Pan",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			-0.9,
			0.11,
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