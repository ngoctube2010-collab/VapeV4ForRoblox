local v1 = {
	["name"] = "LookoutsLongbow",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 580,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3A2C20",
		"2C2622",
		"684A32",
		"8E3E2E",
		"4E3A2A",
		"A8873A",
		"B49A6A"
	},
	["joints"] = {
		{
			["name"] = "String",
			["pivot"] = nil,
			["pivot"] = {
				0,
				0.08,
				0.5,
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
				0.55,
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
				-0.55,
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
				2.95,
				0.5,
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
				-2.95,
				0.5,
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
	["vertices"] = 158,
	["triangles"] = 276,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0387, -0.92, -0.1121 },
	["hi"] = { 0.195, 0.6393, 0.14 },
	["areas"] = {
		0.695,
		0.645,
		0.018,
		0.337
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
			["size"] = { 0.19, 0.14, 1.26 }
		}
	}
}
local v4 = {
	["name"] = "LimbUpper",
	["joint"] = "LimbUpper",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 72,
	["triangles"] = 132,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0866, -0.0013, -0.1 },
	["hi"] = { 0.0866, 3.01, 0.555 },
	["areas"] = {
		[5] = 1.013,
		[6] = 0.254
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				0.843,
				0.082,
				-1,
				0,
				0,
				0,
				-0.0964,
				0.9953,
				0,
				0.9953,
				0.0964
			},
			["size"] = { 0.151, 0.099, 1.694 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				2.318,
				0.332,
				-1,
				0,
				0,
				0,
				-0.2574,
				0.9663,
				0,
				0.9663,
				0.2574
			},
			["size"] = { 0.101, 0.079, 1.308 }
		}
	}
}
local v5 = {
	["name"] = "LimbLower",
	["joint"] = "LimbLower",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 72,
	["triangles"] = 132,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0866, -3.01, -0.1 },
	["hi"] = { 0.0866, 0.0013, 0.555 },
	["areas"] = {
		[5] = 1.013,
		[6] = 0.254
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				-0.843,
				0.082,
				1,
				0,
				0,
				0,
				0.0964,
				-0.9953,
				0,
				0.9953,
				0.0964
			},
			["size"] = { 0.151, 0.099, 1.694 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				-2.318,
				0.332,
				1,
				0,
				0,
				0,
				0.2574,
				-0.9663,
				0,
				0.9663,
				0.2574
			},
			["size"] = { 0.101, 0.079, 1.308 }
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
	["lo"] = { -0.0285, -3.42, -0.0243 },
	["hi"] = { 0.0285, 0, 0.03 },
	["areas"] = {
		[2] = 0.047,
		[7] = 0.389
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				0,
				-1.71,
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
			["size"] = { 3.42, 0.034, 0.034 }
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
	["hi"] = { 0.0141, 3.58, 0.0141 },
	["areas"] = {
		[7] = 0.407
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				0,
				1.79,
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
			["size"] = { 3.58, 0.034, 0.034 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6, v7})
v1.parts = v2
v1.meta = {
	["draw"] = 1.45,
	["bendUpper"] = 0.1754,
	["bendLower"] = -0.172,
	["turnUpper"] = -0.4547,
	["turnLower"] = 0.4413,
	["drawError"] = 0.0231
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
			0.08,
			0.5,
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
			0.08,
			0.5,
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
			0.08,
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
			3.5,
			0.5,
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
			-3.5,
			0.5,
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