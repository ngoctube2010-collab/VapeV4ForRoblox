local v1 = {
	["name"] = "Laurel",
	["group"] = "Items",
	["class"] = "armour_head",
	["triangles"] = 360,
	["hash"] = "0270a46f4c14b639",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"A8802A",
		"D4A73A",
		"B98A2A",
		"EBC764"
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
	["vertices"] = 224,
	["triangles"] = 360,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.8494, 0.2952, -0.8299 },
	["hi"] = { 0.8494, 0.5641, 0.8498 },
	["areas"] = {
		1.388,
		0.532,
		0.805,
		0.443
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.485,
				0.42,
				-0.578,
				0.766,
				0,
				-0.6428,
				0,
				1,
				0,
				0.6428,
				0,
				0.766
			},
			["size"] = { 0.6, 0.16, 0.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.754,
				0.42,
				-0.044,
				0.0581,
				0,
				-0.9983,
				0,
				1,
				0,
				0.9983,
				0,
				0.0581
			},
			["size"] = { 0.6, 0.16, 0.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.549,
				0.42,
				0.518,
				-0.6862,
				0,
				-0.7274,
				0,
				1,
				0,
				0.7274,
				0,
				-0.6862
			},
			["size"] = { 0.6, 0.16, 0.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.42,
				0.755,
				-1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				-1
			},
			["size"] = { 0.6, 0.16, 0.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.549,
				0.42,
				0.518,
				-0.6862,
				0,
				0.7274,
				0,
				1,
				0,
				-0.7274,
				0,
				-0.6862
			},
			["size"] = { 0.6, 0.16, 0.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.754,
				0.42,
				-0.044,
				0.0581,
				0,
				0.9983,
				0,
				1,
				0,
				-0.9983,
				0,
				0.0581
			},
			["size"] = { 0.6, 0.16, 0.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.485,
				0.42,
				-0.578,
				0.766,
				0,
				0.6428,
				0,
				1,
				0,
				-0.6428,
				0,
				0.766
			},
			["size"] = { 0.6, 0.16, 0.08 }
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
	}
}
return v1