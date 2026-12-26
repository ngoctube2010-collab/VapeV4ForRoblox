local v1 = {
	["name"] = "LeatherVest",
	["group"] = "Items",
	["class"] = "armour",
	["triangles"] = 492,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7E5536",
		"5A3A26",
		"E2CFA0",
		"5B5F64",
		"9C6E46"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 288,
	["triangles"] = 492,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.618, -0.96, -0.78 },
	["hi"] = { 1.618, 1.1222, 0.64 },
	["areas"] = {
		20.213,
		14.685,
		0.438,
		0.175,
		0.501
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, 0 },
			["size"] = { 2.12, 1.92, 1.21 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, -0.62, 0 },
			["size"] = { 2.2, 0.24, 1.29 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				1.28,
				0.9,
				0,
				0.9272,
				0.3746,
				0,
				-0.3746,
				0.9272,
				0,
				0,
				0,
				1
			},
			["size"] = { 0.66, 0.3, 1.16 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-1.28,
				0.9,
				0,
				0.9272,
				-0.3746,
				0,
				0.3746,
				0.9272,
				0,
				0,
				0,
				1
			},
			["size"] = { 0.66, 0.3, 1.16 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Grip",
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