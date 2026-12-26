local v1 = {
	["name"] = "RockStackSlate",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 1460,
	["hash"] = "bb63fae59d3366e4",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"343A40",
		"727A82",
		"4C5560",
		"BAC4AE",
		"939F86",
		"D4DACB",
		"56606A",
		"626B74",
		"474F58",
		"5A626B"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Stones",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 281,
	["triangles"] = 542,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.2151, -1, -5.8557 },
	["hi"] = { 6.4589, 8.6871, 5.4233 },
	["areas"] = {
		[1] = 97.162,
		[2] = 81.371,
		[3] = 150.901,
		[7] = 134.053,
		[8] = 52.899,
		[9] = 17.002,
		[10] = 16.087
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-1.3,
				2.498,
				0.2,
				0.89,
				-0.1251,
				0.4384,
				0.0696,
				0.9876,
				0.1406,
				-0.4505,
				-0.0947,
				0.8877
			},
			["size"] = { 7.6, 5.8, 5.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				2.9,
				3.897,
				1.6,
				0.8008,
				-0.2146,
				-0.5592,
				0.1811,
				0.9767,
				-0.1154,
				0.5709,
				-0.0089,
				0.821
			},
			["size"] = { 4.3, 8.7, 3.7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = {
				2.1,
				1.486,
				-2.9,
				0.6769,
				-0.0831,
				0.7314,
				0.2581,
				0.9573,
				-0.1301,
				-0.6893,
				0.2769,
				0.6695
			},
			["size"] = { 4.2, 3.6, 3.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = {
				-3.9,
				0.76,
				-2,
				0.8466,
				0.1341,
				-0.515,
				-0.2669,
				0.9442,
				-0.1928,
				0.4605,
				0.3007,
				0.8352
			},
			["size"] = { 2.5, 2, 2.7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = {
				-2.6,
				0.239,
				3.6,
				0.4351,
				-0.0534,
				0.8988,
				-0.0192,
				0.9975,
				0.0686,
				-0.9002,
				-0.0471,
				0.433
			},
			["size"] = { 3, 1.7, 2.4 }
		}
	}
}
local v4 = {
	["name"] = "Moss",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 490,
	["triangles"] = 918,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.364, 0.1136, -4.8024 },
	["hi"] = { 4.6942, 8.6602, 5.5117 },
	["areas"] = {
		[4] = 110.594,
		[5] = 52.747,
		[6] = 40.582
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { -1.3, 2.4, 0.2 },
			["size"] = { 2, 0.4, 2 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["sink"] = 1
}
v1.sockets = {}
return v1