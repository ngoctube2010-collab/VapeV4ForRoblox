local v1 = {
	["name"] = "WyrmscaleBow",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 544,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3E5266",
		"2C3B4B",
		"7895AC",
		"8CEBFF",
		"A9C4D6",
		"C9DCE8",
		"6AA6C6",
		"E8F6FC",
		"A9D8EC",
		"C9D6DE"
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
	["vertices"] = 112,
	["triangles"] = 196,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0339, -0.5114, -0.1121 },
	["hi"] = { 0.195, 0.5114, 0.1121 },
	["areas"] = {
		0.543,
		0.525,
		0.014,
		0.018
	},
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
			["size"] = { 0.18, 0.14, 1 }
		}
	}
}
local v4 = {
	["name"] = "LimbUpper",
	["joint"] = "LimbUpper",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 91,
	["triangles"] = 154,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0779, -0.0019, -0.0568 },
	["hi"] = { 0.0779, 2.07, 0.4555 },
	["areas"] = {
		[1] = 0.687,
		[5] = 0.088,
		[6] = 0.058,
		[7] = 0.003,
		[8] = 0.006,
		[9] = 0.046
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
			["size"] = { 0.157, 0.095, 0.981 }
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
			["size"] = { 0.112, 0.077, 1.025 }
		}
	}
}
local v5 = {
	["name"] = "LimbLower",
	["joint"] = "LimbLower",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 91,
	["triangles"] = 154,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0779, -2.07, -0.0568 },
	["hi"] = { 0.0779, 0.0019, 0.4555 },
	["areas"] = {
		[1] = 0.687,
		[5] = 0.088,
		[6] = 0.058,
		[7] = 0.012,
		[8] = 0.003,
		[9] = 0.04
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
			["size"] = { 0.157, 0.095, 0.981 }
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
			["size"] = { 0.112, 0.077, 1.025 }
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
		[2] = 0.043,
		[10] = 0.263
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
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
		[10] = 0.277
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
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