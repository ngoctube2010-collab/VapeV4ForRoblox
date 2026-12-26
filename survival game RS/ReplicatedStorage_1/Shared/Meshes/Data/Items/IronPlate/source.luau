local v1 = {
	["name"] = "IronPlate",
	["group"] = "Items",
	["class"] = "armour_body",
	["triangles"] = 580,
	["hash"] = "51386cea4eede622",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3C4046",
		"7A4B34",
		"585D64",
		"737980",
		"222428",
		"CDD2D7"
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
	["vertices"] = 200,
	["triangles"] = 364,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.04, -1.1, -0.86 },
	["hi"] = { 1.04, 1.14, 0.825 },
	["areas"] = {
		2.381,
		2.42,
		9.122,
		3.702,
		15.865,
		0.094
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, -0.065, -0.702 },
			["size"] = { 2.06, 2.03, 0.235 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 1.06, -0.645 },
			["size"] = { 1.34, 0.12, 0.35 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, -0.065, 0.702 },
			["size"] = { 2.06, 2.03, 0.235 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 1.06, 0.645 },
			["size"] = { 1.34, 0.12, 0.35 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -1.02, -0.065, 0 },
			["size"] = { 0.04, 2.03, 1.17 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -0.85, 1.05, 0 },
			["size"] = { 0.36, 0.1, 1.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 1.02, -0.065, 0 },
			["size"] = { 0.04, 2.03, 1.17 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0.85, 1.05, 0 },
			["size"] = { 0.36, 0.1, 1.6 }
		}
	}
}
local v4 = {
	["name"] = "PauldronL",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 70,
	["triangles"] = 108,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.145, 0.42, -0.6 },
	["hi"] = { -1, 1.185, 0.6 },
	["areas"] = {
		[1] = 0.038,
		[3] = 3.583,
		[4] = 1.295,
		[6] = 0.053
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -1.55, 1.092, 0 },
			["size"] = { 1.1, 0.185, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { -2.065, 0.89, 0 },
			["size"] = { 0.09, 0.22, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { -2.07, 0.6, 0 },
			["size"] = { 0.1, 0.36, 1.12 }
		}
	}
}
local v5 = {
	["name"] = "PauldronR",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 70,
	["triangles"] = 108,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { 1, 0.42, -0.6 },
	["hi"] = { 2.145, 1.185, 0.6 },
	["areas"] = {
		[1] = 0.038,
		[3] = 3.583,
		[4] = 1.295,
		[6] = 0.053
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 1.55, 1.092, 0 },
			["size"] = { 1.1, 0.185, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 2.065, 0.89, 0 },
			["size"] = { 0.09, 0.22, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 2.07, 0.6, 0 },
			["size"] = { 0.1, 0.36, 1.12 }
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