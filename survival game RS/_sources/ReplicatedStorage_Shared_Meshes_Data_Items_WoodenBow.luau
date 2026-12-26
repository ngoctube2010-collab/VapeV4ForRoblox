local v1 = {
	["name"] = "WoodenBow",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 424,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"6A4E36",
		"8A6646",
		"684A32",
		"4F3A28",
		"B49A6A",
		"8E7850"
	},
	["joints"] = {
		{
			["name"] = "String",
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
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 104,
	["triangles"] = 184,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0297, -0.5107, -0.1072 },
	["hi"] = { 0.19, 0.5107, 0.1072 },
	["areas"] = { 0.509, 0.49, 0.014 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.03,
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
			["size"] = { 0.17, 0.13, 1 }
		}
	}
}
local v4 = {
	["name"] = "LimbUpper",
	["joint"] = "LimbUpper",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 54,
	["triangles"] = 100,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0736, -0.0018, -0.05 },
	["hi"] = { 0.0736, 2, 0.47 },
	["areas"] = {
		[1] = 0.641,
		[4] = 0.064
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
			["size"] = { 0.147, 0.091, 0.981 }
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
			["size"] = { 0.102, 0.073, 1.025 }
		}
	}
}
local v5 = {
	["name"] = "LimbLower",
	["joint"] = "LimbLower",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 54,
	["triangles"] = 100,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0736, -2, -0.05 },
	["hi"] = { 0.0736, 0.0018, 0.47 },
	["areas"] = {
		[1] = 0.641,
		[4] = 0.064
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
			["size"] = { 0.147, 0.091, 0.981 }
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
			["size"] = { 0.102, 0.073, 1.025 }
		}
	}
}
local v6 = {
	["name"] = "StringUpper",
	["joint"] = "StringUpper",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 18,
	["triangles"] = 28,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0285, -2.31, -0.0243 },
	["hi"] = { 0.0285, 0, 0.03 },
	["areas"] = {
		[5] = 0.263,
		[6] = 0.043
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
			["size"] = { 2.31, 0.034, 0.034 }
		}
	}
}
local v7 = {
	["name"] = "StringLower",
	["joint"] = "StringLower",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 8,
	["triangles"] = 12,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0141, 0, -0.0141 },
	["hi"] = { 0.0141, 2.43, 0.0141 },
	["areas"] = {
		[5] = 0.277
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
			["size"] = { 2.43, 0.034, 0.034 }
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