local v1 = {
	["name"] = "ArbiterMask",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 848,
	["hash"] = "2768d9fcd54f91fa",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"F2F0EA",
		"8E8D88",
		"0A0A0B",
		"E5322D",
		"FFE3E0",
		"3B3F44"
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
	["vertices"] = 278,
	["triangles"] = 536,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.38, 0.06, 0 },
	["hi"] = { 0.38, 1.14, 0.305 },
	["areas"] = { 1.686, 0.018, 0.262 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.6, 0.13 },
			["size"] = { 0.76, 1.08, 0.26 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0.7,
				0.275,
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
			["size"] = { 0.05, 0.34, 0.34 }
		}
	}
}
local v4 = {
	["name"] = "Eye",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 152,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1128, 0.5872, 0.29 },
	["hi"] = { 0.1128, 0.8128, 0.338 },
	["areas"] = {
		[4] = 0.099,
		[5] = 0.007
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0.7,
				0.31,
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
			["size"] = { 0.04, 0.23, 0.23 }
		}
	}
}
local v5 = {
	["name"] = "Rim",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 160,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.4028, 0.0276, -0.03 },
	["hi"] = { 0.4028, 1.1724, 0.035 },
	["areas"] = {
		[6] = 0.681
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 0.06, 0 },
			["size"] = { 0.46, 0.06, 0.08 }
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