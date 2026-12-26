local v1 = {
	["name"] = "TrenchParapet",
	["group"] = "Hoarfell",
	["class"] = "kit",
	["triangles"] = 228,
	["hash"] = "c35f3ebaadc98ff5",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"ECEBE6",
		"D3D2CC",
		"17181A",
		"26292D",
		"E0A21A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Block",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 24,
	["triangles"] = 44,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.8, -0.8, -3 },
	["hi"] = { 0.8, 0.8, 3 },
	["areas"] = { 36.112, 4.224 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, 0 },
			["size"] = { 1.6, 1.6, 6 }
		}
	}
}
local v4 = {
	["name"] = "Trim",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 124,
	["triangles"] = 184,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.82, -0.65, -2.965 },
	["hi"] = { 0.82, 0.92, 2.965 },
	["areas"] = {
		[3] = 4.08,
		[4] = 0.751,
		[5] = 0.684
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.85, 0 },
			["size"] = { 0.36, 0.14, 3.6 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {}
return v1