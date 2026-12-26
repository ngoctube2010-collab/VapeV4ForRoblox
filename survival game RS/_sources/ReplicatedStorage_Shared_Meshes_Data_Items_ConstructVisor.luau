local v1 = {
	["name"] = "ConstructVisor",
	["group"] = "Items",
	["class"] = "armour_head",
	["triangles"] = 340,
	["hash"] = "79937c98bbf6389e",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"F2F0EA",
		"26282B",
		"3B3F44",
		"C9C8C2",
		"17181A",
		"E5322D"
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
	["vertices"] = 118,
	["triangles"] = 224,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.87, -0.4183, -0.87 },
	["hi"] = { 0.87, 1.04, 0.87 },
	["areas"] = {
		11.537,
		5.459,
		1.013,
		2.42
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.887, 0 },
			["size"] = { 1.24, 0.305, 1.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -0.74, 0.72, 0 },
			["size"] = { 0.24, 0.2, 1.72 }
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
			["cframe"] = { 0.74, 0.72, 0 },
			["size"] = { 0.24, 0.2, 1.72 }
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
			["cframe"] = { 0, 0.72, -0.74 },
			["size"] = { 1.24, 0.2, 0.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.72, 0.74 },
			["size"] = { 1.24, 0.2, 0.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.11, 0.798 },
			["size"] = { 1.72, 1.02, 0.125 }
		}
	}
}
local v4 = {
	["name"] = "Trim",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 50,
	["triangles"] = 88,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.89, -0.33, -0.87 },
	["hi"] = { 0.89, 0.29, -0.6 },
	["areas"] = {
		[3] = 1.023,
		[5] = 2.091
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 0.145, -0.798 },
			["size"] = { 1.72, 0.95, 0.125 }
		}
	}
}
local v5 = {
	["name"] = "Light",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 16,
	["triangles"] = 28,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.56, 0.08, -0.87 },
	["hi"] = { 0.56, 0.17, -0.82 },
	["areas"] = {
		[6] = 0.269
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 0.125, -0.845 },
			["size"] = { 1.12, 0.09, 0.05 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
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