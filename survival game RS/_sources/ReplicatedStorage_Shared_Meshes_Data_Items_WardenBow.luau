local v1 = {
	["name"] = "WardenBow",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 680,
	["hash"] = "023e30390d282a8b",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E3D25",
		"3D7CC4",
		"2A5688",
		"E6DBC0",
		"F1ECE0"
	},
	["joints"] = {
		{
			["name"] = "String",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				0.06,
				0.42,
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
			["name"] = "LimbUpper",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				0.42,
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
			["name"] = "LimbLower",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				-0.42,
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
			["name"] = "StringUpper",
			["parent"] = "LimbUpper",
			["pivot"] = nil,
			["pivot"] = {
				0,
				1.95,
				0.42,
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
			["name"] = "StringLower",
			["parent"] = "LimbLower",
			["pivot"] = nil,
			["pivot"] = {
				0,
				-1.95,
				0.42,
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
	["name"] = "Riser",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 152,
	["triangles"] = 284,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.04, -0.5404, -0.1201 },
	["hi"] = { 0.2301, 0.5404, 0.1201 },
	["areas"] = { 0.65, 0.246, 0.307 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.04,
				0,
				0,
				-1,
				0,
				0,
				0,
				0,
				1,
				0,
				1,
				0
			},
			["size"] = { 0.185, 0.175, 1.04 }
		}
	}
}
local v4 = {
	["name"] = "LimbUpper",
	["joint"] = "LimbUpper",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 88,
	["triangles"] = 168,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1571, -0.0031, -0.0877 },
	["hi"] = { 0.1571, 2.1272, 0.4902 },
	["areas"] = {
		[1] = 1.307,
		[4] = 0.394
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.488,
				0.052,
				-1,
				0,
				0,
				0,
				-0.1071,
				0.9943,
				0,
				0.9943,
				0.1071
			},
			["size"] = { 0.295, 0.171, 0.981 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				1.463,
				0.262,
				-1,
				0,
				0,
				0,
				-0.3074,
				0.9516,
				0,
				0.9516,
				0.3074
			},
			["size"] = { 0.205, 0.133, 1.025 }
		}
	}
}
local v5 = {
	["name"] = "LimbLower",
	["joint"] = "LimbLower",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 88,
	["triangles"] = 168,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1571, -2.1272, -0.0877 },
	["hi"] = { 0.1571, 0.0031, 0.4902 },
	["areas"] = {
		[1] = 1.307,
		[4] = 0.394
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				-0.488,
				0.052,
				1,
				0,
				0,
				0,
				0.1071,
				-0.9943,
				0,
				0.9943,
				0.1071
			},
			["size"] = { 0.295, 0.171, 0.981 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				-1.463,
				0.262,
				1,
				0,
				0,
				0,
				0.3074,
				-0.9516,
				0,
				0.9516,
				0.3074
			},
			["size"] = { 0.205, 0.133, 1.025 }
		}
	}
}
local v6 = {
	["name"] = "StringUpper",
	["joint"] = "StringUpper",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 24,
	["triangles"] = 40,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0312, -2.31, -0.036 },
	["hi"] = { 0.0312, 0, 0.036 },
	["areas"] = {
		[3] = 0.059,
		[5] = 0.364
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				-1.155,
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
			["size"] = { 2.31, 0.048, 0.048 }
		}
	}
}
local v7 = {
	["name"] = "StringLower",
	["joint"] = "StringLower",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 12,
	["triangles"] = 20,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0225, 0, -0.026 },
	["hi"] = { 0.0225, 2.43, 0.026 },
	["areas"] = {
		[5] = 0.383
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				1.215,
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
			["size"] = { 2.43, 0.048, 0.048 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6, v7})
v1.parts = v2
v1.meta = {
	["draw"] = 1.35,
	["bendUpper"] = 0.2561,
	["bendLower"] = -0.2504,
	["turnUpper"] = -0.6421,
	["turnLower"] = 0.6209,
	["drawError"] = 0.03
}
v1.sockets = {
	{
		["name"] = "Support",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0.08,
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
		["name"] = "Grip",
		["joint"] = "String",
		["frame"] = nil,
		["frame"] = {
			0,
			0.06,
			0.42,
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
		["name"] = "Nock",
		["joint"] = "String",
		["frame"] = nil,
		["frame"] = {
			-0.06,
			0.06,
			0.42,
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
		["name"] = "Rest",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			-0.06,
			0.06,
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
		["name"] = "TipUpper",
		["joint"] = "LimbUpper",
		["frame"] = nil,
		["frame"] = {
			0,
			2.37,
			0.42,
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
		["name"] = "TipLower",
		["joint"] = "LimbLower",
		["frame"] = nil,
		["frame"] = {
			0,
			-2.37,
			0.42,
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