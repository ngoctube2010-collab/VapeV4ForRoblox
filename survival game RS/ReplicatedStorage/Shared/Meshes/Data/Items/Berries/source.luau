local v1 = {
	["name"] = "Berries",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 618,
	["hash"] = "62fa2685917d955e",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7A70A6",
		"4A3F7E",
		"2C2442",
		"6A5038",
		"564890",
		"3E3468",
		"4E3A28",
		"5E7A3A",
		"48602E",
		"77944A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Berries",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 192,
	["triangles"] = 320,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.2107, 0.312, -0.224 },
	["hi"] = { 0.2478, 0.649, 0.2345 },
	["areas"] = {
		[1] = 0.126,
		[2] = 0.201,
		[3] = 0.073,
		[5] = 0.201,
		[6] = 0.135
	},
	["prims"] = {
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0.03, 0.398, 0.113 },
			["size"] = { 0.196, 0.196, 0.196 }
		},
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0.125, 0.41, -0.002 },
			["size"] = { 0.196, 0.196, 0.196 }
		},
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0.06, 0.422, -0.103 },
			["size"] = { 0.196, 0.196, 0.196 }
		},
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -0.084, 0.398, -0.066 },
			["size"] = { 0.196, 0.196, 0.196 }
		},
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { -0.092, 0.41, 0.054 },
			["size"] = { 0.196, 0.196, 0.196 }
		},
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0.092, 0.572, 0.057 },
			["size"] = { 0.172, 0.172, 0.172 }
		}
	}
}
local v4 = {
	["name"] = "Sprig",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 160,
	["triangles"] = 298,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1651, 0.1958, -0.1015 },
	["hi"] = { 0.2873, 0.7816, 0.1809 },
	["areas"] = {
		[4] = 0.044,
		[7] = 0.066,
		[8] = 0.088,
		[9] = 0.058,
		[10] = 0.03
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				0.01,
				0.44,
				0.01,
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
			["size"] = { 0.48, 0.052, 0.052 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = {
				0.14,
				0.69,
				0.02,
				0.8956,
				-0.3618,
				0.2588,
				0.3746,
				0.9272,
				0,
				-0.24,
				0.097,
				0.9659
			},
			["size"] = { 0.22, 0.03, 0.11 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = {
				-0.09,
				0.71,
				-0.03,
				0.8214,
				0.383,
				-0.4226,
				-0.4226,
				0.9063,
				0,
				0.383,
				0.1786,
				0.9063
			},
			["size"] = { 0.2, 0.03, 0.1 }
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