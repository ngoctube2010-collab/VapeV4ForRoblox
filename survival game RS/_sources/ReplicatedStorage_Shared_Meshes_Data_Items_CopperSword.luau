local v1 = {
	["name"] = "CopperSword",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 770,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"DC7429",
		"FFE3BE",
		"FAA45C",
		"8C3E1A",
		"684A32"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Hilt",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 334,
	["triangles"] = 624,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1275, -0.6, -0.518 },
	["hi"] = { 0.1275, 0.6294, 0.518 },
	["areas"] = {
		[1] = 0.602,
		[3] = 0.043,
		[4] = 0.603,
		[5] = 0.407
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.59,
				0,
				0,
				1,
				0,
				-1,
				0,
				0,
				0,
				0,
				1
			},
			["size"] = { 0.134, 0.108, 1 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				0.005,
				0,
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
			["size"] = { 0.85, 0.143, 0.143 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				-0.485,
				0,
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
			["size"] = { 0.13, 0.257, 0.257 }
		}
	}
}
local v4 = {
	["name"] = "Blade",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 74,
	["triangles"] = 146,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0682, 0.5, -0.19 },
	["hi"] = { 0.0682, 3.95, 0.19 },
	["areas"] = {
		1.901,
		0.593,
		0.687,
		0.272
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 2.225, 0 },
			["size"] = { 0.088, 3.45, 0.323 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["blade"] = 3.45
}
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
			-0.5,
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
		}
	},
	{
		["name"] = "Head",
		["frame"] = nil,
		["frame"] = {
			0,
			2.5,
			-0.19,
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
			3.95,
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
	}
}
return v1