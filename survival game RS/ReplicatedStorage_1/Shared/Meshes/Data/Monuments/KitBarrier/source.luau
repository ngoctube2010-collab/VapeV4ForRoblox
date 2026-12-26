local v1 = {
	["name"] = "KitBarrier",
	["group"] = "Monuments",
	["class"] = "ruin",
	["triangles"] = 536,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E8A82",
		"6F6C66",
		"5A5750",
		"B8902F",
		"7E6524",
		"7A4B34",
		"7D6D52",
		"9C8A68"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Barrier",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 316,
	["triangles"] = 536,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.0342, 0, -1.25 },
	["hi"] = { 6.0288, 3.7721, 1.25 },
	["areas"] = {
		96.07,
		48.035,
		66.686,
		13.92,
		6.96,
		1.148,
		10.233,
		16.009
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 1.9, 0 },
			["size"] = { 12, 3.8, 1.8 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {}
return v1