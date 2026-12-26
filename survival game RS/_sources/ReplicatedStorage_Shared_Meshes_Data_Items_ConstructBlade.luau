local v1 = {
	["name"] = "ConstructBlade",
	["group"] = "Items",
	["class"] = "gear",
	["triangles"] = 774,
	["hash"] = "8d220e1f0fcb246e",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"ECEBE6",
		"1C1D20",
		"8C939B",
		"3B3F44",
		"D9DDE1",
		"E5322D"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Hilt",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 296,
	["triangles"] = 564,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.165, -0.72, -0.68 },
	["hi"] = { 0.165, 0.64, 0.68 },
	["areas"] = {
		1.867,
		0.767,
		0.533,
		0.404
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.6, 0 },
			["size"] = { 0.32, 0.24, 0.36 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, -0.03, 0 },
			["size"] = { 0.2, 0.9, 0.22 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.53, 0 },
			["size"] = { 0.3, 0.22, 1.36 }
		}
	}
}
local v4 = {
	["name"] = "Blade",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 67,
	["triangles"] = 122,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.092, 0.64, -0.3 },
	["hi"] = { 0.092, 4.34, 0.3 },
	["areas"] = {
		[1] = 3.187,
		[2] = 1.117,
		[5] = 1.525
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 2.33, 0 },
			["size"] = { 0.17, 3.38, 0.552 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 4.18, -0.1 },
			["size"] = { 0.117, 0.32, 0.2 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				4.18,
				0.1,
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
			["size"] = { 0.117, 0.32, 0.2 }
		}
	}
}
local v5 = {
	["name"] = "Light",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 88,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.107, 0.86, -0.19 },
	["hi"] = { 0.107, 1.56, -0.11 },
	["areas"] = {
		[6] = 0.264
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 1.21, -0.15 },
			["size"] = { 0.21, 0.7, 0.08 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["blade"] = 3.7
}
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
			0,
			-0.45,
			0,
			0,
			0,
			-1,
			0,
			1,
			0,
			1,
			0,
			0
		}
	},
	{
		["name"] = "Head",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			2.8,
			-0.2,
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
		["name"] = "Tip",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			4.34,
			0,
			1,
			0,
			0,
			0,
			0,
			-1,
			0,
			1,
			0
		}
	},
	{
		["name"] = "TrailBase",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1,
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