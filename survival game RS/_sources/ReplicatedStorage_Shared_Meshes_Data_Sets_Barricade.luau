local v1 = {
	["name"] = "Barricade",
	["group"] = "Sets",
	["class"] = "kit",
	["triangles"] = 422,
	["hash"] = "6e6b9bf282e4afe2",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"17181A",
		"C8312C",
		"8E8F8C",
		"E0A21A",
		"5E5F5C",
		"7A7B78",
		"6E6E6A",
		"ECEBE6",
		"4E4F4C",
		"A7A8A4",
		"565B62"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Foot",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 52,
	["triangles"] = 36,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -5.2, 0, -1.605 },
	["hi"] = { 5.2, 0.96, 1.605 },
	["areas"] = { 33.439, 6.31 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.225, 0 },
			["size"] = { 10.4, 0.45, 3.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.7, 0 },
			["size"] = { 10.4, 0.5, 2.4 }
		}
	}
}
local v4 = {
	["name"] = "Panel",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 236,
	["triangles"] = 142,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -5, 0.8, -0.631 },
	["hi"] = { 5, 7.4, 0.631 },
	["areas"] = {
		[1] = 5.508,
		[3] = 154.646,
		[4] = 15.36,
		[5] = 1.452,
		[6] = 4.275,
		[7] = 15.36,
		[8] = 2.88,
		[9] = 2
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 4.1, 0 },
			["size"] = { 10, 6.6, 1.2 }
		}
	}
}
local v5 = {
	["name"] = "Cap",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 140,
	["triangles"] = 244,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -5.1, 7.4, -0.7 },
	["hi"] = { 5.1, 8.08, 0.7 },
	["areas"] = {
		[10] = 35.089,
		[11] = 1.308
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = { 0, 7.6, 0 },
			["size"] = { 10.2, 0.4, 1.4 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["sink"] = 0.5,
	["bandLow"] = 4.7,
	["bandHigh"] = 5.5
}
v1.sockets = {}
return v1