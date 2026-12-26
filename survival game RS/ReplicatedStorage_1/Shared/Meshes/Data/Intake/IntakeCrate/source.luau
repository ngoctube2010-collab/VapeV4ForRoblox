local v1 = {
	["name"] = "IntakeCrate",
	["group"] = "Intake",
	["class"] = "kit",
	["triangles"] = 1060,
	["hash"] = "5bb476a5fe41c2fd",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"ECEBE6",
		"4B4C4A",
		"C9C8C2",
		"0A0A0B",
		"17181A",
		"E5322D",
		"4A4E54",
		"3B3F44",
		"565B62",
		"FFB000"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Body",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 256,
	["triangles"] = 372,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2, 0.3, -2.12 },
	["hi"] = { 2.12, 4, 2 },
	["areas"] = {
		89.097,
		4.045,
		40.059,
		1.227,
		0.519,
		0.37
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 2, 0 },
			["size"] = { 4, 4, 4 }
		}
	}
}
local v4 = {
	["name"] = "Steel",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 400,
	["triangles"] = 688,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.11, 0, -2.18 },
	["hi"] = { 2.11, 4.12, 2.18 },
	["areas"] = {
		[7] = 15.041,
		[8] = 80.127,
		[9] = 25.428,
		[10] = 2.61
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { -1.25, 0.15, 0 },
			["size"] = { 0.7, 0.3, 3.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 1.25, 0.15, 0 },
			["size"] = { 0.7, 0.3, 3.9 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["size"] = 4
}
v1.sockets = {}
return v1