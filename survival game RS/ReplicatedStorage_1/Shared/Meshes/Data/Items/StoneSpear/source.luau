local v1 = {
	["name"] = "StoneSpear",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 392,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"6A4E36",
		"4F3A28",
		"8A6646",
		"B49A6A",
		"9A968C",
		"7E7A72"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shaft",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 195,
	["triangles"] = 350,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.13, -0.13, -3.3824 },
	["hi"] = { 0.13, 0.13, 2.3 },
	["areas"] = {
		3.071,
		0.155,
		0.616,
		0.616
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0,
				-0.55,
				0,
				0,
				1,
				0,
				1,
				0,
				-1,
				0,
				0
			},
			["size"] = { 5.6, 0.169, 0.169 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0,
				0.12,
				0,
				0,
				-1,
				0,
				1,
				0,
				1,
				0,
				0
			},
			["size"] = { 0.6, 0.211, 0.211 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0,
				-3.2,
				0,
				0,
				-1,
				0,
				1,
				0,
				1,
				0,
				0
			},
			["size"] = { 0.38, 0.239, 0.239 }
		}
	}
}
local v4 = {
	["name"] = "Head",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 23,
	["triangles"] = 42,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1683, -0.0615, -4.3605 },
	["hi"] = { 0.1888, 0.0718, -3.3284 },
	["areas"] = {
		[5] = 0.096,
		[6] = 0.405
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 0, -3.68 },
			["size"] = { 0.36, 0.1, 0.5 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 0, -4.18 },
			["size"] = { 0.3, 0.08, 0.34 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Grip",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			0,
			-1,
			0,
			0,
			0,
			0,
			-1,
			0,
			-1,
			0
		}
	},
	{
		["name"] = "Support",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-1.45,
			-1,
			0,
			0,
			0,
			0,
			-1,
			0,
			-1,
			0
		}
	},
	{
		["name"] = "Tip",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-4.35,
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
		["name"] = "Head",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-4.35,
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