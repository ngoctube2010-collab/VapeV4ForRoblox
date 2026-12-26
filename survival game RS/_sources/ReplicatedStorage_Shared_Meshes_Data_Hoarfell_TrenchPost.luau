local v1 = {
	["name"] = "TrenchPost",
	["group"] = "Hoarfell",
	["class"] = "kit",
	["triangles"] = 188,
	["hash"] = "3aa2a9498e3eb8b7",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"ECEBE6",
		"26292D",
		"E0A21A",
		"17181A",
		"FFFFFF"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Post",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 176,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.55, -0.5, -0.55 },
	["hi"] = { 0.55, 4.7, 0.55 },
	["areas"] = {
		11.838,
		3.654,
		2.061,
		2.268
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 2, 0 },
			["size"] = { 0.6, 5, 0.6 }
		}
	}
}
local v4 = {
	["name"] = "Light",
	["joint"] = nil,
	["tint"] = "Light",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 8,
	["triangles"] = 12,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1, 3.15, -0.38 },
	["hi"] = { 0.1, 4.05, -0.3 },
	["areas"] = {
		[5] = 0.536
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 3.6, -0.34 },
			["size"] = { 0.2, 0.9, 0.08 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {}
return v1