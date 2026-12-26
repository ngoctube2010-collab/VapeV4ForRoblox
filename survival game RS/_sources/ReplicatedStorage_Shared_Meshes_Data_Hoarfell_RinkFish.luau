local v1 = {
	["name"] = "RinkFish",
	["group"] = "Hoarfell",
	["class"] = "set",
	["triangles"] = 990,
	["hash"] = "d6299745bb15ea8c",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7FAFC6",
		"9CC8DC",
		"56B4A3",
		"BFE3F0",
		"DDF3F0",
		"84C4BC",
		"A9DCD6",
		"3E857E",
		"F4FAFB"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Base",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 60,
	["triangles"] = 84,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.2145, 0, -1.2875 },
	["hi"] = { 2.2145, 0.9, 1.2875 },
	["areas"] = {
		17.52,
		11.827,
		10.724,
		9.303,
		7.839
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0.45,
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
			["size"] = { 0.9, 3.4, 3.4 }
		}
	}
}
local v4 = {
	["name"] = "Body",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 507,
	["triangles"] = 906,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.9364, 0.8266, -1.1407 },
	["hi"] = { 3.1528, 6.1133, 1.1407 },
	["areas"] = {
		[3] = 14.409,
		[5] = 17.09,
		[6] = 13.665,
		[7] = 26.415,
		[8] = 1.233,
		[9] = 0.072
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { -0.1, 2.2, 0 },
			["size"] = { 1, 2.6, 0.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				-0.2,
				4.3,
				0,
				0.9945,
				0.1045,
				0,
				-0.1045,
				0.9945,
				0,
				0,
				0,
				1
			},
			["size"] = { 4.9, 1.5, 1 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Top",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			-0.2,
			5.3,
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