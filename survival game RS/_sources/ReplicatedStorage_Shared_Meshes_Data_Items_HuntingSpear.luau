local v1 = {
	["name"] = "HuntingSpear",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 802,
	["hash"] = "9af93db57837fa65",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"A8743F",
		"5A6068",
		"4F9A45",
		"356B2F",
		"F3F6F8",
		"BCC5CE"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shaft",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 320,
	["triangles"] = 600,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1155, -0.1155, -3.02 },
	["hi"] = { 0.1155, 0.1155, 2.3 },
	["areas"] = {
		3.057,
		0.262,
		0.979,
		0.719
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
				-0.36,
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
			["size"] = { 5.32, 0.178, 0.178 }
		}
	}
}
local v4 = {
	["name"] = "Head",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 107,
	["triangles"] = 202,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.37, -0.1176, -4.35 },
	["hi"] = { 0.37, 0.1176, -2.92 },
	["areas"] = {
		[2] = 0.617,
		[5] = 0.453,
		[6] = 0.547
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0,
				0,
				-3.125,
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
			["size"] = { 0.41, 0.192, 0.192 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				0,
				-3.65,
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
			["size"] = { 0.156, 0.8, 0.552 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				-0.1,
				0,
				-4.2,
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
			["size"] = { 0.115, 0.3, 0.2 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0.1,
				0,
				-4.2,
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
			["size"] = { 0.115, 0.3, 0.2 }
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
		["joint"] = nil,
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
		["joint"] = nil,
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
		["joint"] = nil,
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