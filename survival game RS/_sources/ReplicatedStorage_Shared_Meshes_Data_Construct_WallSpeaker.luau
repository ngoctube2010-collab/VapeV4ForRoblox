local v1 = {
	["name"] = "WallSpeaker",
	["group"] = "Construct",
	["class"] = "dressing",
	["triangles"] = 148,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3B3F44",
		"565B62",
		"1C1D20",
		"07080A",
		"FFFFFF"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Cluster",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 84,
	["triangles"] = 138,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.8342, -1.5415, -3.1148 },
	["hi"] = { 1.8342, 1.4, 0 },
	["areas"] = {
		19.898,
		3.515,
		3.404,
		6.074
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.2, -0.1 },
			["size"] = { 1.2, 2.4, 0.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.12, -0.6 },
			["size"] = { 0.44, 0.44, 0.8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.12, -1.15 },
			["size"] = { 2.2, 0.44, 0.3 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.334,
				-2.067,
				0,
				0,
				1,
				-0.2419,
				0.9703,
				0,
				-0.9703,
				-0.2419,
				0
			},
			["size"] = { 1.8, 1.152, 1.152 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-1.042,
				-0.626,
				-2.044,
				-0.2017,
				-0.0503,
				0.9781,
				-0.2419,
				0.9703,
				0,
				-0.9491,
				-0.2366,
				-0.2079
			},
			["size"] = { 1.8, 1.152, 1.152 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				1.042,
				-0.626,
				-2.044,
				0.2017,
				0.0503,
				0.9781,
				-0.2419,
				0.9703,
				0,
				-0.9491,
				-0.2366,
				0.2079
			},
			["size"] = { 1.8, 1.152, 1.152 }
		}
	}
}
local v4 = {
	["name"] = "Led",
	["tint"] = "Light",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 8,
	["triangles"] = 10,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.12, 0.93, -0.28 },
	["hi"] = { 0.12, 1.17, -0.2 },
	["areas"] = {
		[5] = 0.134
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 1.05, -0.24 },
			["size"] = { 0.24, 0.24, 0.08 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Mouth",
		["frame"] = nil,
		["frame"] = {
			0,
			0.1162,
			-2.9406,
			1,
			0,
			0,
			0,
			0.9703,
			0.2419,
			0,
			-0.2419,
			0.9703
		}
	},
	{
		["name"] = "Led",
		["frame"] = nil,
		["frame"] = {
			0,
			1.05,
			-0.28,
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