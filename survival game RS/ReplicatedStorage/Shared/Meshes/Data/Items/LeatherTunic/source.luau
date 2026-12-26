local v1 = {
	["name"] = "LeatherTunic",
	["group"] = "Items",
	["class"] = "armour_body",
	["triangles"] = 550,
	["hash"] = "61b696c859470b47",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7E5536",
		"5A3A26",
		"3A2618",
		"E2CFA0",
		"5B5F64",
		"9C6E46"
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
	["vertices"] = 264,
	["triangles"] = 362,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.04, -1.12, -0.86 },
	["hi"] = { 1.04, 1.12, 0.84 },
	["areas"] = {
		11.946,
		5.598,
		15.961,
		0.176,
		0.046,
		0.317
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.075, -0.697 },
			["size"] = { 2.06, 2.05, 0.225 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 1.05, -0.64 },
			["size"] = { 1.34, 0.1, 0.34 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.075, 0.697 },
			["size"] = { 2.06, 2.05, 0.225 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 1.05, 0.64 },
			["size"] = { 1.34, 0.1, 0.34 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -1.02, -0.075, 0 },
			["size"] = { 0.04, 2.05, 1.17 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -0.85, 1.04, 0 },
			["size"] = { 0.36, 0.08, 1.58 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 1.02, -0.075, 0 },
			["size"] = { 0.04, 2.05, 1.17 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0.85, 1.04, 0 },
			["size"] = { 0.36, 0.08, 1.58 }
		}
	}
}
local v4 = {
	["name"] = "PauldronL",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 90,
	["triangles"] = 94,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.132, 0.42, -0.606 },
	["hi"] = { -1, 1.185, 0.606 },
	["areas"] = {
		[1] = 3.583,
		[2] = 1.333,
		[4] = 0.053
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -1.55, 1.092, 0 },
			["size"] = { 1.1, 0.185, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -2.065, 0.89, 0 },
			["size"] = { 0.09, 0.22, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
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
	["vertices"] = 90,
	["triangles"] = 94,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { 1, 0.42, -0.606 },
	["hi"] = { 2.132, 1.185, 0.606 },
	["areas"] = {
		[1] = 3.583,
		[2] = 1.333,
		[4] = 0.053
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 1.55, 1.092, 0 },
			["size"] = { 1.1, 0.185, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 2.065, 0.89, 0 },
			["size"] = { 0.09, 0.22, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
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