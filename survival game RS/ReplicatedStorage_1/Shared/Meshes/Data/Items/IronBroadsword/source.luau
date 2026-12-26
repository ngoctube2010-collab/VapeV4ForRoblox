local v1 = {
	["name"] = "IronBroadsword",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 630,
	["hash"] = "6d21e58ecec99bc9",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5A6068",
		"4F9A45",
		"356B2F",
		"F3F6F8",
		"BCC5CE",
		"8D97A2"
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
	["vertices"] = 260,
	["triangles"] = 496,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1663, -0.72, -0.75 },
	["hi"] = { 0.1663, 0.725, 0.75 },
	["areas"] = { 1.995, 0.596, 0.375 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				-0.61,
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
			["size"] = { 0.22, 0.346, 0.346 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0,
				-0.05,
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
			["size"] = { 0.9, 0.192, 0.192 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.56, 0 },
			["size"] = { 0.3, 0.34, 1.5 }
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
	["lo"] = { -0.087, 0.62, -0.31 },
	["hi"] = { 0.087, 4.25, 0.31 },
	["areas"] = {
		[4] = 1.713,
		[5] = 2.673,
		[6] = 1.289
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 2.16, 0 },
			["size"] = { 0.16, 3.08, 0.57 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 3.975, -0.125 },
			["size"] = { 0.122, 0.55, 0.25 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				3.975,
				0.125,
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
			["size"] = { 0.122, 0.55, 0.25 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["blade"] = 3.63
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
			-0.5,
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
			-0.112,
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
			4.25,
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
			1.4875,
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