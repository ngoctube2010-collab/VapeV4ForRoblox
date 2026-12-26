local v1 = {
	["name"] = "ConstructHeart",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 1756,
	["hash"] = "0db34c1af2c4e1eb",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"F2F0EA",
		"8E8D88",
		"3B3F44",
		"17181A",
		"6E747B",
		"E5322D",
		"FFE3E0"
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
	["vertices"] = 446,
	["triangles"] = 864,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.4656, 0.16, -0.285 },
	["hi"] = { 0.4656, 1.03, 0.285 },
	["areas"] = {
		[1] = 3.029,
		[2] = 0.085,
		[4] = 0.481
	},
	["prims"] = {
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -0.19, 0.74, 0 },
			["size"] = { 0.58, 0.58, 0.476 }
		},
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0.19, 0.74, 0 },
			["size"] = { 0.58, 0.58, 0.476 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.4,
				0,
				0,
				0,
				1,
				0,
				-1,
				0,
				1,
				0,
				0
			},
			["size"] = { 0.42, 0.44, 0.7 }
		}
	}
}
local v4 = {
	["name"] = "Steel",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 320,
	["triangles"] = 616,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.2158, 0.4642, -0.27 },
	["hi"] = { 0.2158, 1.17, 0.27 },
	["areas"] = {
		[3] = 0.868,
		[5] = 0.169
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0.68,
				0,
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
			["size"] = { 0.54, 0.44, 0.44 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				-0.1,
				1.055,
				0.02,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 0.23, 0.15, 0.15 }
		}
	}
}
local v5 = {
	["name"] = "Core",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 144,
	["triangles"] = 276,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1275, 0.5525, -0.31 },
	["hi"] = { 0.1275, 0.8075, 0.318 },
	["areas"] = {
		[6] = 0.286,
		[7] = 0.007
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				0.68,
				0,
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
			["size"] = { 0.62, 0.26, 0.26 }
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
	},
	{
		["name"] = "Mouth",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.3,
			0,
			1,
			0,
			0,
			0,
			0,
			-1,
			0,
			1,
			0
		}
	},
	{
		["name"] = "Head",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.3,
			-0.15,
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