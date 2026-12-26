local v1 = {
	["name"] = "IronSword",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 1164,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"585D64",
		"CDD2D7",
		"3C4046",
		"4F3A28",
		"8A6646",
		"737980"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Hilt",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 576,
	["triangles"] = 1080,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.086, -0.72, -0.67 },
	["hi"] = { 0.086, 0.52, 0.67 },
	["areas"] = {
		[1] = 0.631,
		[3] = 0.364,
		[4] = 0.401,
		[5] = 0.643,
		[6] = 0.104
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.46, 0 },
			["size"] = { 0.1, 0.1, 1.24 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				-0.01,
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
			["size"] = { 0.82, 0.143, 0.143 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.55, 0 },
			["size"] = { 0.12, 0.277, 0.277 }
		}
	}
}
local v4 = {
	["name"] = "Blade",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 43,
	["triangles"] = 84,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0461, 0.51, -0.14 },
	["hi"] = { 0.0461, 4.25, 0.14 },
	["areas"] = { 1.596, 0.651, 0.416 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 2.38, 0 },
			["size"] = { 0.092, 3.74, 0.238 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["blade"] = 3.74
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
			2.8,
			-0.112,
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
			4.25,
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