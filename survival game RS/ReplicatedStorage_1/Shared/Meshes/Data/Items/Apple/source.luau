local v1 = {
	["name"] = "Apple",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 319,
	["hash"] = "83cef602727633e7",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"A63A2C",
		"84302A",
		"9A3428",
		"C47A3A",
		"D0954A",
		"B9482F",
		"B8A050",
		"4E3A28",
		"5E7A3A",
		"48602E"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Fruit",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 122,
	["triangles"] = 240,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.2677, 0.29, -0.2677 },
	["hi"] = { 0.2677, 0.672, 0.2677 },
	["areas"] = {
		0.273,
		0.068,
		0.175,
		0.136,
		0.018,
		0.083,
		0.041
	},
	["prims"] = {
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.48, 0 },
			["size"] = { 0.52, 0.5, 0.52 }
		}
	}
}
local v4 = {
	["name"] = "Stalk",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 40,
	["triangles"] = 79,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0225, 0.6261, -0.0872 },
	["hi"] = { 0.2342, 0.8288, 0.0354 },
	["areas"] = {
		[8] = 0.019,
		[9] = 0.03,
		[10] = 0.03
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = {
				0.01,
				0.71,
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
			["size"] = { 0.14, 0.05, 0.05 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = {
				0.11,
				0.77,
				-0.02,
				0.8138,
				-0.2962,
				0.5,
				0.342,
				0.9397,
				0,
				-0.4698,
				0.171,
				0.866
			},
			["size"] = { 0.18, 0.03, 0.09 }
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
			0.78,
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
			0.78,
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