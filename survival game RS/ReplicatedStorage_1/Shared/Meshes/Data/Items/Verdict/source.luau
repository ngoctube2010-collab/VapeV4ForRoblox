local v1 = {
	["name"] = "Verdict",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 1298,
	["hash"] = "2e6c817ce29f4f18",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"ECEBE6",
		"3B3F44",
		"1C1D20",
		"8C939B",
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
	["vertices"] = 404,
	["triangles"] = 772,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.18, -0.79, -0.975 },
	["hi"] = { 0.18, 0.7932, 0.975 },
	["areas"] = {
		3.202,
		0.666,
		0.709,
		0.429
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.66, 0 },
			["size"] = { 0.36, 0.26, 0.4 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				-0.045,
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
			["size"] = { 0.97, 0.211, 0.211 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.59, 0 },
			["size"] = { 0.34, 0.42, 1.95 }
		}
	}
}
local v4 = {
	["name"] = "Blade",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 73,
	["triangles"] = 134,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.107, 0.62, -0.43 },
	["hi"] = { 0.107, 5.1, 0.43 },
	["areas"] = {
		[1] = 4.528,
		[3] = 2.294,
		[5] = 2.234
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 2.46, 0 },
			["size"] = { 0.19, 3.68, 0.791 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 4.7, -0.165 },
			["size"] = { 0.14, 0.8, 0.33 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				4.7,
				0.165,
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
			["size"] = { 0.14, 0.8, 0.33 }
		}
	}
}
local v5 = {
	["name"] = "Light",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 208,
	["triangles"] = 392,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.18, -0.72, -0.975 },
	["hi"] = { 0.18, 3.9, 0.975 },
	["areas"] = {
		[6] = 1.7
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 2.42, 0 },
			["size"] = { 0.25, 2.95, 0.09 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["blade"] = 4.48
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
			3.4,
			-0.15,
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
			5.1,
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