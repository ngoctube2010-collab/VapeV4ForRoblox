local v1 = {
	["name"] = "ConstructNeedle",
	["group"] = "Items",
	["class"] = "gear",
	["triangles"] = 550,
	["hash"] = "d5286fe1f9d2207d",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"ECEBE6",
		"1C1D20",
		"8C939B",
		"F3F6F8",
		"BCC5CE",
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
	["vertices"] = 232,
	["triangles"] = 440,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.145, -0.56, -0.35 },
	["hi"] = { 0.145, 0.4, 0.35 },
	["areas"] = { 0.879, 0.725, 0.27 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.47, 0 },
			["size"] = { 0.26, 0.18, 0.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, -0.07, 0 },
			["size"] = { 0.17, 0.62, 0.19 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.32, 0 },
			["size"] = { 0.26, 0.16, 0.7 }
		}
	}
}
local v4 = {
	["name"] = "Blade",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 13,
	["triangles"] = 22,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.07, 0.4, -0.14 },
	["hi"] = { 0.07, 2.1, 0.14 },
	["areas"] = {
		[4] = 0.469,
		[5] = 0.424
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 1, 0 },
			["size"] = { 0.14, 1.2, 0.258 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 1.85, -0.05 },
			["size"] = { 0.108, 0.5, 0.1 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				1.85,
				0.05,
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
			["size"] = { 0.108, 0.5, 0.1 }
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
	["lo"] = { -0.09, 0.48, -0.04 },
	["hi"] = { 0.09, 0.9, 0.04 },
	["areas"] = {
		[6] = 0.159
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 0.69, 0 },
			["size"] = { 0.18, 0.42, 0.08 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["blade"] = 1.7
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
			1.35,
			-0.1,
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
			2.1,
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
			0.6,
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