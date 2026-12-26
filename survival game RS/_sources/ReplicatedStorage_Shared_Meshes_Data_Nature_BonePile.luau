local v1 = {
	["name"] = "BonePile",
	["group"] = "Nature",
	["class"] = "pickup",
	["triangles"] = 248,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = { "E2D8C2", "BBAE94", "5E5446" },
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Bones",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 154,
	["triangles"] = 248,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.0355, -0.1455, -1.6426 },
	["hi"] = { 2.5373, 0.8909, 1.664 },
	["areas"] = { 13.284, 5.353, 0.18 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.25,
				0.22,
				-0.075,
				0.9319,
				-0.0129,
				-0.3624,
				0.0138,
				0.9999,
				0,
				0.3624,
				-0.005,
				0.932
			},
			["size"] = { 2.897, 0.306, 0.306 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.525,
				0.295,
				0,
				0.5975,
				0.0543,
				0.8,
				-0.0905,
				0.9959,
				0,
				-0.7967,
				-0.0724,
				0.6
			},
			["size"] = { 2.761, 0.27, 0.27 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.85,
				0.15,
				-0.35,
				0.5647,
				0,
				0.8253,
				0,
				1,
				0,
				-0.8253,
				0,
				0.5647
			},
			["size"] = { 2.302, 0.234, 0.234 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -0.45, 0.5, 1 },
			["size"] = { 1.5, 1, 1.25 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 1.752, 0.436, 0.912 },
			["size"] = { 1.57, 0.792, 0.962 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["height"] = 0.84,
	["radius"] = 2.66
}
v1.sockets = {
	{
		["name"] = "Hit",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.422,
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