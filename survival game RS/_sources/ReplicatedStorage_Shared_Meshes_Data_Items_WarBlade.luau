local v1 = {
	["name"] = "WarBlade",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 786,
	["hash"] = "57482bd7afc53afe",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"E2B13C",
		"B3302A",
		"7E1F1B",
		"A8792A",
		"F3F6F8",
		"BCC5CE"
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
	["vertices"] = 342,
	["triangles"] = 652,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.19, -0.807, -0.9 },
	["hi"] = { 0.19, 0.5442, 0.9 },
	["areas"] = {
		2.742,
		0.462,
		0.25,
		0.698
	},
	["prims"] = {
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.645, 0 },
			["size"] = { 0.36, 0.324, 0.36 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0,
				-0.16,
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
			["size"] = { 0.68, 0.192, 0.192 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.36, 0 },
			["size"] = { 0.34, 0.38, 1.8 }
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
	["lo"] = { -0.1, 0.4, -0.39 },
	["hi"] = { 0.1, 4.75, 0.39 },
	["areas"] = {
		[1] = 1.815,
		[5] = 2.261,
		[6] = 3.764
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 2.175, 0 },
			["size"] = { 0.18, 3.55, 0.718 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 4.35, -0.16 },
			["size"] = { 0.14, 0.8, 0.32 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				4.35,
				0.16,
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
			["size"] = { 0.14, 0.8, 0.32 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["blade"] = 4.35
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
			4.75,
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