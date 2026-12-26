local v1 = {
	["name"] = "FiringStep",
	["group"] = "Hoarfell",
	["class"] = "kit",
	["triangles"] = 184,
	["hash"] = "2ea606bbaaa67b28",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3B3F44",
		"4A4E54",
		"565B62",
		"26292D",
		"E0A21A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Step",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 112,
	["triangles"] = 184,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.82, -0.75, -2.02 },
	["hi"] = { 0.82, 0.766, 2.02 },
	["areas"] = {
		26.932,
		14.404,
		1.384,
		15.678,
		1.794
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.075, 0 },
			["size"] = { 1.6, 1.35, 4 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {}
return v1