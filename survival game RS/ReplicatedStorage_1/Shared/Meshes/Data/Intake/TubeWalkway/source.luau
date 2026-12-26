local v1 = {
	["name"] = "TubeWalkway",
	["group"] = "Intake",
	["class"] = "kit",
	["triangles"] = 245,
	["hash"] = "3961351f8be42734",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"26292D",
		"3B3F44",
		"565B62",
		"17181A",
		"E9A413",
		"4A4E54",
		"D6D4CC"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Frame",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 108,
	["triangles"] = 128,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -8, -0.1, -3.8 },
	["hi"] = { 8, 0.205, 3.8 },
	["areas"] = { 123.84, 26.199, 9.224 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, -0.005, 0 },
			["size"] = { 16, 0.19, 7.6 }
		}
	}
}
local v4 = {
	["name"] = "Deck",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 72,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -7.97, -0.02, -2.55 },
	["hi"] = { 7.97, 0.12, 3.42 },
	["areas"] = {
		[6] = 103.787
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 0.06, 0.435 },
			["size"] = { 16, 0.12, 5.97 }
		}
	}
}
local v5 = {
	["name"] = "Paint",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 53,
	["triangles"] = 45,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -8, 0.09, -3.44 },
	["hi"] = { 8, 0.13, 2.595 },
	["areas"] = {
		[4] = 5.92,
		[5] = 5.92,
		[7] = 3.78
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 0.125, -3.07 },
			["size"] = { 16, 0.03, 0.74 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["length"] = 16,
	["width"] = 7.6
}
v1.sockets = {}
return v1