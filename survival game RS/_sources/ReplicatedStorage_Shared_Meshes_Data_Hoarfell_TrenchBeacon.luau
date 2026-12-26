local v1 = {
	["name"] = "TrenchBeacon",
	["group"] = "Hoarfell",
	["class"] = "kit",
	["triangles"] = 296,
	["hash"] = "40944542b85ab87f",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3B3F44",
		"A7A8A4",
		"17181A",
		"E0A21A",
		"565B62"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Mast",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 184,
	["triangles"] = 296,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.2, -0.5, -1.025 },
	["hi"] = { 1.2, 8.55, 1.025 },
	["areas"] = {
		21.117,
		15.575,
		3.365,
		0.813,
		2.921
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 4, 0 },
			["size"] = { 0.6, 9, 0.6 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Lamp",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			8.75,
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