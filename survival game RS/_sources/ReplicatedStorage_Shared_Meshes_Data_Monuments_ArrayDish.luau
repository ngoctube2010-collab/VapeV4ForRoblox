local v1 = {
	["name"] = "ArrayDish",
	["group"] = "Monuments",
	["class"] = "ruin",
	["triangles"] = 2320,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E8A82",
		"5A5750",
		"A39F96",
		"3F4347",
		"7A4B34",
		"B8902F",
		"6F6C66",
		"5C3826",
		"7E6524",
		"5C6166"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Footing",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 192,
	["triangles"] = 376,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -11.9063, 0, -11.9063 },
	["hi"] = { 11.9063, 3.94, 11.9063 },
	["areas"] = {
		626.333,
		905.154,
		422.499,
		14.246,
		23.744
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				1.9,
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
			["size"] = { 3.8, 22.6, 22.6 }
		}
	}
}
local v4 = {
	["name"] = "Pier",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 556,
	["triangles"] = 976,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -7.6636, 3.5463, -7.6636 },
	["hi"] = { 7.6636, 27.6291, 7.6636 },
	["areas"] = {
		684.019,
		102.164,
		880.5,
		139.056,
		14.209,
		234.212,
		505.498,
		28.856,
		20.928
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 15.7, 0 },
			["size"] = { 8.6, 23.8, 8.6 }
		}
	}
}
local v5 = {
	["name"] = "Gantry",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 288,
	["triangles"] = 508,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -7.46, 23.9244, -7.46 },
	["hi"] = { 7.46, 29.0566, 7.46 },
	["areas"] = {
		[4] = 379.713,
		[5] = 15.336,
		[10] = 33.465
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 26.65, 0 },
			["size"] = { 13, 0.3, 13 }
		}
	}
}
local v6 = {
	["name"] = "Drum",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 256,
	["triangles"] = 460,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.5116, 27.6, -4.5116 },
	["hi"] = { 4.5116, 31, 4.5116 },
	["areas"] = {
		[4] = 150.407,
		[8] = 138.036,
		[9] = 25.714,
		[10] = 178.249
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 29.3, 0 },
			["size"] = { 7.4, 3.4, 7.4 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "head",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			31,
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