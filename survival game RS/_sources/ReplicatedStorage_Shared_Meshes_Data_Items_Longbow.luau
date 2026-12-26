local v1 = {
	["name"] = "Longbow",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 680,
	["hash"] = "2003ae45d37d7814",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"A8743F",
		"4F9A45",
		"356B2F",
		"C99A55",
		"5A6068",
		"F1ECE0"
	},
	["joints"] = {
		{
			["name"] = "String",
			["parent"] = nil,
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
			["parent"] = nil,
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
			["parent"] = nil,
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
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 152,
	["triangles"] = 284,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.04, -0.6639, -0.1201 },
	["hi"] = { 0.2301, 0.6639, 0.1201 },
	["areas"] = { 0.791, 0.246, 0.307 },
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
			["size"] = { 0.185, 0.175, 1.3 }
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
	["lo"] = { -0.1524, -0.0023, -0.0831 },
	["hi"] = { 0.1524, 3.09, 0.5665 },
	["areas"] = {
		[4] = 1.842,
		[5] = 0.29
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0.738,
				0.062,
				-1,
				0,
				0,
				0,
				-0.0844,
				0.9964,
				0,
				0.9964,
				0.0844
			},
			["size"] = { 0.285, 0.162, 1.48 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				2.213,
				0.312,
				-1,
				0,
				0,
				0,
				-0.2464,
				0.9692,
				0,
				0.9692,
				0.2464
			},
			["size"] = { 0.195, 0.126, 1.522 }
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
	["lo"] = { -0.1524, -3.09, -0.0831 },
	["hi"] = { 0.1524, 0.0023, 0.5665 },
	["areas"] = {
		[4] = 1.842,
		[5] = 0.29
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				-0.738,
				0.062,
				1,
				0,
				0,
				0,
				0.0844,
				-0.9964,
				0,
				0.9964,
				0.0844
			},
			["size"] = { 0.285, 0.162, 1.48 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				-2.213,
				0.312,
				1,
				0,
				0,
				0,
				0.2464,
				-0.9692,
				0,
				0.9692,
				0.2464
			},
			["size"] = { 0.195, 0.126, 1.522 }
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
	["lo"] = { -0.0312, -3.42, -0.036 },
	["hi"] = { 0.0312, 0, 0.036 },
	["areas"] = {
		[3] = 0.059,
		[6] = 0.537
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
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
			["size"] = { 3.42, 0.048, 0.048 }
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
	["hi"] = { 0.0225, 3.58, 0.026 },
	["areas"] = {
		[6] = 0.562
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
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
			["size"] = { 3.58, 0.048, 0.048 }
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
		["joint"] = nil,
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