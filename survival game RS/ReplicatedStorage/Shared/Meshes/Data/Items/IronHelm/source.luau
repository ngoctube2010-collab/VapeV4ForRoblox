local v1 = {
	["name"] = "IronHelm",
	["group"] = "Items",
	["class"] = "armour_head",
	["triangles"] = 380,
	["hash"] = "44a1732711160cad",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"585D64",
		"222428",
		"3C4046",
		"737980",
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
	["vertices"] = 222,
	["triangles"] = 380,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.9, -0.3871, -0.9 },
	["hi"] = { 0.91, 1.08, 0.91 },
	["areas"] = {
		7.721,
		5.514,
		2.816,
		2.727,
		0.146
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.892, 0 },
			["size"] = { 1.24, 0.315, 1.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -0.74, 0.745, 0 },
			["size"] = { 0.24, 0.25, 1.72 }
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
			["cframe"] = { 0.74, 0.745, 0 },
			["size"] = { 0.24, 0.25, 1.72 }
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
			["cframe"] = { 0, 0.745, -0.74 },
			["size"] = { 1.24, 0.25, 0.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.745, 0.74 },
			["size"] = { 1.24, 0.25, 0.24 }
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
			["cframe"] = { 0, 0.13, 0.798 },
			["size"] = { 1.72, 0.98, 0.125 }
		}
	}
}
__set_list(v2, 1, {v3})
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