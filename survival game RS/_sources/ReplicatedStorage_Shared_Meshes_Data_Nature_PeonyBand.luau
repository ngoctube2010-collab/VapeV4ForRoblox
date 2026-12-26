local v1 = {
	["name"] = "PeonyBand",
	["group"] = "Nature",
	["class"] = "dressing",
	["triangles"] = 250,
	["hash"] = "e89012f4d01c42d1",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3E7A34",
		"CFCFCF",
		"EFEFEF",
		"FFFFFF",
		"53903F",
		"2C5E27",
		"DFDFDF"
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
	["vertices"] = 80,
	["triangles"] = 100,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.2084, 0.2509, -0.2443 },
	["hi"] = { 0.6536, 0.6924, 0.6843 },
	["areas"] = {
		[2] = 3.441,
		[3] = 2,
		[4] = 0.271
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 0.5, 0 },
			["size"] = { 1.6, 0.5, 0.9 }
		}
	}
}
local v4 = {
	["name"] = "BloomB",
	["joint"] = nil,
	["tint"] = "Bloom",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 100,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.6699, 0.2462, -0.6769 },
	["hi"] = { 1.1592, 0.7052, 0.1863 },
	["areas"] = {
		[2] = 3.328,
		[3] = 1.941,
		[4] = 0.264
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 0.5, 0 },
			["size"] = { 1.6, 0.5, 0.9 }
		}
	}
}
local v5 = {
	["name"] = "Leaves",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 52,
	["triangles"] = 50,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.0488, 0, -0.8066 },
	["hi"] = { 1.0429, 0.6351, 0.783 },
	["areas"] = {
		[1] = 6.079,
		[5] = 0.577,
		[6] = 0.6
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 0.15, 0 },
			["size"] = { 2, 0.3, 1.2 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.sockets = {}
return v1