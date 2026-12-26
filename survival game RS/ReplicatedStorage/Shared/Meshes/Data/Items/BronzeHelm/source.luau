local v1 = {
	["name"] = "BronzeHelm",
	["group"] = "Items",
	["class"] = "armour_head",
	["triangles"] = 380,
	["hash"] = "19b5e7782de56aa3",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"705B3A",
		"2C2112",
		"8F7649",
		"3F3220",
		"AC9262"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 146,
	["triangles"] = 280,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.875, -0.304, -0.875 },
	["hi"] = { 0.875, 0.99, 0.875 },
	["areas"] = {
		4.033,
		5.158,
		2.519,
		1.195
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.868, 0 },
			["size"] = { 1.24, 0.265, 1.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -0.74, 0.67, 0 },
			["size"] = { 0.24, 0.1, 1.72 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -0.798, 0.46, 0 },
			["size"] = { 0.125, 0.32, 1.72 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0.74, 0.67, 0 },
			["size"] = { 0.24, 0.1, 1.72 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0.798, 0.46, 0 },
			["size"] = { 0.125, 0.32, 1.72 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.67, -0.74 },
			["size"] = { 1.24, 0.1, 0.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.67, 0.74 },
			["size"] = { 1.24, 0.1, 0.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.46, -0.798 },
			["size"] = { 1.72, 0.32, 0.125 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.46, 0.798 },
			["size"] = { 1.72, 0.32, 0.125 }
		}
	}
}
local v4 = {
	["name"] = "Trim",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 76,
	["triangles"] = 100,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.895, 0.02, -0.925 },
	["hi"] = { 0.895, 1.095, 0.8505 },
	["areas"] = {
		[3] = 0.864,
		[5] = 0.11
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 1.03, 0 },
			["size"] = { 0.13, 0.08, 0.9 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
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
			-0.3,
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