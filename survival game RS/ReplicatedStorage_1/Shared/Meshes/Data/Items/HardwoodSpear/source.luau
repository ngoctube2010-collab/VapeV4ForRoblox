local v1 = {
	["name"] = "HardwoodSpear",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 650,
	["hash"] = "59fe012c51b99030",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"A8743F",
		"6E4A2A",
		"CBB27C",
		"9C8456",
		"2E2622",
		"C59562"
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
	["vertices"] = 328,
	["triangles"] = 616,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1155, -0.1155, -3.15 },
	["hi"] = { 0.1155, 0.1155, 2.288 },
	["areas"] = {
		3.063,
		0.167,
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
				-0.485,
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
			["size"] = { 5.33, 0.178, 0.178 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0,
				0,
				2.18,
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
			["size"] = { 0.216, 0.216, 0.216 }
		}
	}
}
local v4 = {
	["name"] = "Point",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 19,
	["triangles"] = 34,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.25, -0.085, -4.25 },
	["hi"] = { 0.25, 0.085, -3.1 },
	["areas"] = {
		[5] = 0.473,
		[6] = 0.434
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				0,
				-3.51,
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
			["size"] = { 0.17, 0.82, 0.46 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				-0.085,
				0,
				-4.085,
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
			["size"] = { 0.115, 0.33, 0.17 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0.085,
				0,
				-4.085,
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
			["size"] = { 0.115, 0.33, 0.17 }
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
			-4.25,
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
			-4.25,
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