local v1 = {
	["name"] = "BushBundle",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 2072,
	["hash"] = "b7a4d564199b51ee",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E4430",
		"B8A07A",
		"B49A6A",
		"6F9442",
		"5A7C36",
		"466430"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Stems",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 198,
	["triangles"] = 344,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.314, -0.325, -0.3349 },
	["hi"] = { 0.3168, 1.2204, 0.3347 },
	["areas"] = { 1.413, 0.04, 0.357 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.04,
				0.1,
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
			["size"] = { 0.7, 0.08, 0.08 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.04,
				0.12,
				0.03,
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
			["size"] = { 0.7, 0.08, 0.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.3, 0 },
			["size"] = { 0.24, 0.1, 0.24 }
		}
	}
}
local v4 = {
	["name"] = "Leaves",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 896,
	["triangles"] = 1728,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.4657, 0.3882, -0.4948 },
	["hi"] = { 0.4657, 1.3417, 0.4864 },
	["areas"] = {
		[4] = 2.013,
		[5] = 1.791,
		[6] = 0.895
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				0.78,
				0,
				0.9254,
				-0.1632,
				0.342,
				0.2295,
				0.9595,
				-0.1632,
				-0.3016,
				0.2295,
				0.9254
			},
			["size"] = { 0.7, 0.6, 0.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.2,
				1,
				-0.12,
				0.766,
				0,
				0.6428,
				0.1664,
				0.9659,
				-0.1983,
				-0.6209,
				0.2588,
				0.7399
			},
			["size"] = { 0.55, 0.5, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				-0.18,
				0.95,
				0.15,
				0.8754,
				-0.2346,
				-0.4226,
				0.3258,
				0.9323,
				0.1574,
				0.3571,
				-0.2755,
				0.8925
			},
			["size"] = { 0.55, 0.5, 0.5 }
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
			1.25,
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
			1.25,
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