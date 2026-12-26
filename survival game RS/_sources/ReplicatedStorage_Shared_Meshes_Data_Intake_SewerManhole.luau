local v1 = {
	["name"] = "SewerManhole",
	["group"] = "Intake",
	["class"] = "kit",
	["triangles"] = 752,
	["hash"] = "11b65abfa63bf669",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E8F8C",
		"565B62",
		"17181A",
		"FFB000",
		"0A0A0B",
		"26292D",
		"3B3F44",
		"4A4E54",
		"ECEBE6",
		"E5322D"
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
	["vertices"] = 204,
	["triangles"] = 258,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.5, -0.25, -2.5 },
	["hi"] = { 2.5, 0.18, 2.5 },
	["areas"] = {
		29.752,
		8.495,
		1.699,
		1.774,
		17.138,
		0.294,
		0.538
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.05, -2.25 },
			["size"] = { 5, 0.4, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.05, 2.25 },
			["size"] = { 5, 0.4, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -2.25, -0.05, 0 },
			["size"] = { 0.5, 0.4, 4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 2.25, -0.05, 0 },
			["size"] = { 0.5, 0.4, 4 }
		}
	}
}
local v4 = {
	["name"] = "Lid",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 308,
	["triangles"] = 494,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.98, -0.14, -2 },
	["hi"] = { 1.98, 0.25, 1.98 },
	["areas"] = {
		[2] = 6.228,
		[5] = 0.666,
		[6] = 0.373,
		[7] = 2.375,
		[8] = 34.516,
		[9] = 2.697,
		[10] = 0.154
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 0.05, 0 },
			["size"] = { 4, 0.3, 4 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["lid"] = 4,
	["frame"] = 5
}
v1.sockets = {}
return v1