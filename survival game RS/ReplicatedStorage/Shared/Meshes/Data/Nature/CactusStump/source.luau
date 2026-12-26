local v1 = {
	["name"] = "CactusStump",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 336,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"63805A",
		"4A6444",
		"7A966E",
		"8DA86C",
		"A7BE82",
		"6E8C54"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Bark",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 184,
	["triangles"] = 300,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.3237, -1.288, -1.3237 },
	["hi"] = { 1.3237, 1.8871, 1.3237 },
	["areas"] = { 35.366, 3.552, 11.017 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.156, 0 },
			["size"] = { 2.3, 2.888, 2.3 }
		}
	}
}
local v4 = {
	["name"] = "Cut",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 24,
	["triangles"] = 36,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.058, 1.595, -1.058 },
	["hi"] = { 1.058, 1.68, 1.058 },
	["areas"] = {
		[4] = 9.378,
		[5] = 5.377,
		[6] = 1.286
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 1.62, 0 },
			["size"] = { 2.116, 0.05, 2.116 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["radius"] = 1.347,
	["cutHeight"] = 1.6
}
v1.sockets = {
	{
		["name"] = "Cut",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.6,
			0,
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