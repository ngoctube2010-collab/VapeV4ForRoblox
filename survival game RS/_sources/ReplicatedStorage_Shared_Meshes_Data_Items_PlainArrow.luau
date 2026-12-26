local v1 = {
	["name"] = "PlainArrow",
	["group"] = "Items",
	["class"] = "ammo",
	["triangles"] = 98,
	["hash"] = "1135b509d7b9c066",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"C59562",
		"6E4A2A",
		"B9B0A0",
		"F1ECE0",
		"AA9E8D",
		"6E6457"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Arrow",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 61,
	["triangles"] = 98,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1379, -0.0889, -2.75 },
	["hi"] = { 0.1379, 0.15, 0.025 },
	["areas"] = {
		0.591,
		0.053,
		0.129,
		0.259,
		0.08,
		0.077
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
				-1.185,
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
			["size"] = { 2.31, 0.078, 0.078 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.05, -0.41 },
			["size"] = { 0.05, 0.12, 0.58 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				0,
				-2.37,
				0,
				0,
				1,
				-1,
				0,
				0,
				0,
				-1,
				0
			},
			["size"] = { 0.09, 0.14, 0.221 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				-0.06,
				0,
				-2.595,
				0,
				0,
				1,
				-1,
				0,
				0,
				0,
				-1,
				0
			},
			["size"] = { 0.081, 0.31, 0.12 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0.06,
				0,
				-2.595,
				0,
				0,
				-1,
				1,
				0,
				0,
				0,
				-1,
				0
			},
			["size"] = { 0.081, 0.31, 0.12 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Nock",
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
		["name"] = "Tip",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-2.75,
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