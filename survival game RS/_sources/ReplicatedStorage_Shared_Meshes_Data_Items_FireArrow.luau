local v1 = {
	["name"] = "FireArrow",
	["group"] = "Items",
	["class"] = "ammo",
	["triangles"] = 194,
	["hash"] = "bf3899fd5bb10f43",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7A5434",
		"3E2716",
		"C75F12",
		"FF8A2B",
		"3A2A20",
		"7D848D",
		"5A6068"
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
	["vertices"] = 115,
	["triangles"] = 194,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1379, -0.1, -2.75 },
	["hi"] = { 0.1379, 0.15, 0.025 },
	["areas"] = {
		0.634,
		0.053,
		0.129,
		0.417,
		0.247,
		0.04,
		0.037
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
				-1.27,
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
			["size"] = { 2.48, 0.078, 0.078 }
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
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				0,
				-2.205,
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
			["size"] = { 0.45, 0.18, 0.18 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				0,
				0,
				-2.51,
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
			["size"] = { 0.08, 0.08, 0.156 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				-0.043,
				0,
				-2.65,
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
			["size"] = { 0.072, 0.2, 0.085 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				0.042,
				0,
				-2.65,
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
			["size"] = { 0.072, 0.2, 0.085 }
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