local v1 = {
	["name"] = "HyacinthBand",
	["group"] = "Nature",
	["class"] = "dressing",
	["triangles"] = 320,
	["hash"] = "3d906bcc762805ff",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E9A45",
		"CFCFCF",
		"DFDFDF",
		"EFEFEF",
		"FFFFFF",
		"3E7A34",
		"53903F",
		"2C5E27"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "BloomA",
	["joint"] = nil,
	["tint"] = "Bloom",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 112,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.1156, 0.4628, -0.6852 },
	["hi"] = { 0.809, 1.7995, 0.6596 },
	["areas"] = {
		[2] = 1.987,
		[3] = 2.077,
		[4] = 1.907,
		[5] = 1.401
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 1.05, 0 },
			["size"] = { 1.8, 1.1, 0.9 }
		}
	}
}
local v4 = {
	["name"] = "BloomB",
	["joint"] = nil,
	["tint"] = "Bloom",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 112,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.7711, 0.4398, -0.6535 },
	["hi"] = { 1.1362, 1.7481, 0.66 },
	["areas"] = {
		[2] = 1.732,
		[3] = 1.827,
		[4] = 1.676,
		[5] = 1.226
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 1.05, 0 },
			["size"] = { 1.8, 1.1, 0.9 }
		}
	}
}
local v5 = {
	["name"] = "Leaves",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 112,
	["triangles"] = 96,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.9835, 0, -0.8852 },
	["hi"] = { 0.9906, 0.565, 0.9883 },
	["areas"] = {
		[1] = 0.912,
		[6] = 0.785,
		[7] = 0.935,
		[8] = 0.75
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 0.25, 0 },
			["size"] = { 2, 0.5, 1.2 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.sockets = {}
return v1