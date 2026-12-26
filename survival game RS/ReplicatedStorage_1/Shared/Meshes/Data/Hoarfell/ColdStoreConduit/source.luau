local v1 = {
	["name"] = "ColdStoreConduit",
	["group"] = "Hoarfell",
	["class"] = "dressing",
	["triangles"] = 356,
	["hash"] = "cd26591862cdb29e",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"26292D",
		"565B62",
		"3B3F44",
		"E0A21A",
		"17181A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Duct",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 112,
	["triangles"] = 200,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.33, -0.34, -2.98 },
	["hi"] = { 0.33, 0.22, 2.98 },
	["areas"] = { 11.519, 4.068, 1.013 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.09, 0 },
			["size"] = { 0.56, 0.5, 5.96 }
		}
	}
}
local v4 = {
	["name"] = "Stake",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 88,
	["triangles"] = 156,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { 0.3, -0.3, 2.42 },
	["hi"] = { 0.86, 1.78, 2.98 },
	["areas"] = {
		[1] = 0.23,
		[3] = 1.69,
		[4] = 0.659,
		[5] = 0.688
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0.72, 0.7, 2.7 },
			["size"] = { 0.3, 2, 0.54 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["Length"] = 6
}
v1.sockets = {}
return v1