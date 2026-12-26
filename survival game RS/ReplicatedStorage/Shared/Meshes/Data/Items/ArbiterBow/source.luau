local v1 = {
	["name"] = "ArbiterBow",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 548,
	["hash"] = "b6e662dbdfe0a246",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"1C1D20",
		"8C939B",
		"ECEBE6",
		"3B3F44",
		"D9DDE1",
		"E5322D"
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
	["areas"] = { 0.896, 0.307 },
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
	["vertices"] = 44,
	["triangles"] = 80,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1202, -0.0024, -0.0671 },
	["hi"] = { 0.1202, 2.09, 0.4737 },
	["areas"] = {
		[3] = 1.193,
		[4] = 0.247
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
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
			["size"] = { 0.298, 0.171, 0.981 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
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
			["size"] = { 0.213, 0.133, 1.025 }
		}
	}
}
local v5 = {
	["name"] = "LimbLower",
	["joint"] = "LimbLower",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 44,
	["triangles"] = 80,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1202, -2.09, -0.0671 },
	["hi"] = { 0.1202, 0.0024, 0.4737 },
	["areas"] = {
		[3] = 1.193,
		[4] = 0.247
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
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
			["size"] = { 0.298, 0.171, 0.981 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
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
			["size"] = { 0.213, 0.133, 1.025 }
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
		[4] = 0.059,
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
local v8 = {
	["name"] = "Light",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 24,
	["triangles"] = 44,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.05, 0.11, -0.06 },
	["hi"] = { 0.02, 0.36, 0.06 },
	["areas"] = {
		[6] = 0.098
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0.035, 0.235, 0 },
			["size"] = { 0.13, 0.25, 0.09 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6, v7, v8})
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
			0.09,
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