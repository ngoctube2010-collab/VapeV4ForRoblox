local v1 = {
	["name"] = "BarbedArrow",
	["group"] = "Items",
	["class"] = "ammo",
	["triangles"] = 168,
	["hash"] = "895c2c69e5754485",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7A5434",
		"3E2716",
		"2A5688",
		"3D7CC4",
		"5A6068",
		"33373D"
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
	["vertices"] = 97,
	["triangles"] = 168,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.21, -0.21, -2.75 },
	["hi"] = { 0.21, 0.21, 0.025 },
	["areas"] = {
		0.541,
		0.053,
		0.129,
		0.259,
		0.296,
		0.354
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
				-1.085,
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
			["size"] = { 2.11, 0.078, 0.078 }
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
				-2.235,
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
			["size"] = { 0.08, 0.27, 0.386 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				-0.085,
				0,
				-2.56,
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
			["size"] = { 0.072, 0.38, 0.17 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0.085,
				0,
				-2.56,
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
			["size"] = { 0.072, 0.38, 0.17 }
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