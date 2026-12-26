local v1 = {
	["name"] = "Planter",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 754,
	["hash"] = "4459bd72a65b6dc0",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8A8C86",
		"A2A39C",
		"4A3B2A",
		"6C6E69",
		"3F6A36",
		"6E706B",
		"696A66",
		"747671",
		"2F5530",
		"5B4632",
		"463627",
		"3E7A3A",
		"2F5E2E",
		"4E8A44"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Planter",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 212,
	["triangles"] = 194,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.05, 0, -4.05 },
	["hi"] = { 4.05, 2.4, 4.05 },
	["areas"] = {
		76.125,
		31.637,
		51.8,
		2.246,
		3.317,
		1.521,
		8.691,
		1.203,
		3.702
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 1.2, 0 },
			["size"] = { 8, 2.4, 8 }
		}
	}
}
local v4 = {
	["name"] = "Tree",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 308,
	["triangles"] = 560,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.9406, 1.9435, -3.7959 },
	["hi"] = { 3.832, 7.009, 3.8478 },
	["areas"] = {
		[5] = 3.408,
		[10] = 6.001,
		[11] = 9.142,
		[12] = 68.74,
		[13] = 55.275,
		[14] = 88.106
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = { 0.15, 3.6, 0.1 },
			["size"] = { 0.62, 2.8, 0.62 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = {
				-1.2,
				5.3,
				-1,
				0.9374,
				0.0655,
				0.342,
				-0.0398,
				0.9958,
				-0.0819,
				-0.346,
				0.0632,
				0.9361
			},
			["size"] = { 4.4, 2, 4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 13,
			["cframe"] = {
				1.4,
				5,
				1.2,
				0.9623,
				-0.0842,
				-0.2588,
				0.1136,
				0.9884,
				0.101,
				0.2473,
				-0.1266,
				0.9606
			},
			["size"] = { 4, 1.8, 3.8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 14,
			["cframe"] = {
				1.2,
				5.9,
				-1.4,
				0.7032,
				-0.0739,
				0.7071,
				0.1533,
				0.9869,
				-0.0493,
				-0.6942,
				0.1431,
				0.7054
			},
			["size"] = { 3.6, 1.6, 3.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 14,
			["cframe"] = {
				-1.4,
				5.85,
				1.6,
				0.8172,
				0.0571,
				-0.5736,
				-0.0196,
				0.9973,
				0.0714,
				0.5761,
				-0.0471,
				0.816
			},
			["size"] = { 3.4, 1.8, 3.2 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["sink"] = 0.3
}
v1.sockets = {}
return v1