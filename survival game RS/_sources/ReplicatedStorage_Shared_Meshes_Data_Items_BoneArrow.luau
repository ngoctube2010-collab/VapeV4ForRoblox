local v1 = {
	["name"] = "BoneArrow",
	["group"] = "Items",
	["class"] = "ammo",
	["triangles"] = 102,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8A6C4C",
		"4F3A28",
		"6E5A48",
		"D9D2C2",
		"E2D8C2",
		"684A32"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Arrow",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 65,
	["triangles"] = 102,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1186, -0.0754, -2.7485 },
	["hi"] = { 0.1186, 0.13, 0.03 },
	["areas"] = {
		0.443,
		0.031,
		0.089,
		0.178,
		0.101,
		0.044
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
			["size"] = { 2.33, 0.058, 0.058 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.04, -0.37 },
			["size"] = { 0.04, 0.1, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 0, -2.55 },
			["size"] = { 0.1, 0.06, 0.4 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Nock",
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