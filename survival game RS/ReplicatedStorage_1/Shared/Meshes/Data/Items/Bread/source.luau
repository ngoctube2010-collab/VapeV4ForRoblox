local v1 = {
	["name"] = "Bread",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 572,
	["hash"] = "6c482c6f2296919d",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8B4B1B",
		"6A3211",
		"57290F",
		"793D14",
		"965625",
		"A06B3B"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Loaf",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 296,
	["triangles"] = 572,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.3393, 0.3157, -0.2441 },
	["hi"] = { 0.3393, 0.6514, 0.2441 },
	["areas"] = {
		0.21,
		0.031,
		0.543,
		0.202,
		0.053,
		0.14
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0.45,
				0,
				0.9659,
				0,
				0.2588,
				0,
				1,
				0,
				-0.2588,
				0,
				0.9659
			},
			["size"] = { 0.62, 0.3, 0.36 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.6,
				0,
				0.9659,
				0,
				0.2588,
				0,
				1,
				0,
				-0.2588,
				0,
				0.9659
			},
			["size"] = { 0.56, 0.08, 0.3 }
		}
	}
}
__set_list(v2, 1, {v3})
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
			0.7,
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
			0.7,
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