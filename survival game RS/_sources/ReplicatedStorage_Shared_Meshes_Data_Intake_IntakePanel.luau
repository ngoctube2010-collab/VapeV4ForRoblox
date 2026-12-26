local v1 = {
	["name"] = "IntakePanel",
	["group"] = "Intake",
	["class"] = "kit",
	["triangles"] = 586,
	["hash"] = "f60501ab8dec6f26",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E8F8C",
		"A3A4A0",
		"5E5F5C",
		"4B4C4A",
		"3B3F44",
		"565B62"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Panel",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 278,
	["triangles"] = 446,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -19.85, -8, -1.75 },
	["hi"] = { 19.85, 44, 1.5 },
	["areas"] = {
		4539.506,
		184.181,
		19.928,
		34.786
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 18, 0 },
			["size"] = { 39.7, 52, 3 }
		}
	}
}
local v4 = {
	["name"] = "Coping",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 140,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -20, 44, -1.96 },
	["hi"] = { 20, 45.32, 1.96 },
	["areas"] = {
		[5] = 397.815,
		[6] = 58.229
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 44.6, 0 },
			["size"] = { 40, 1.2, 3.8 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["bay"] = 40
}
v1.sockets = {}
return v1