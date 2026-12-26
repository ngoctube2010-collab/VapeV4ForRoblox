local v1 = {
	["name"] = "PitRingWall",
	["group"] = "Pit",
	["class"] = "kit",
	["triangles"] = 164,
	["hash"] = "297fa8874aa812ae",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E8F8C",
		"5E5F5C",
		"C8312C",
		"17181A",
		"7A7B78",
		"4E4F4C",
		"ECEBE6",
		"3B3F44",
		"565B62"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Wall",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 120,
	["triangles"] = 64,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.3193, -2, -1.531 },
	["hi"] = { 6.3193, 12, 1.5 },
	["areas"] = {
		335.823,
		11.262,
		13.618,
		3.867,
		1.328,
		2.349,
		2.16
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 5, 0 },
			["size"] = { 12.239, 14, 3 }
		}
	}
}
local v4 = {
	["name"] = "Coping",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 66,
	["triangles"] = 100,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.2195, 11.84, -1.9 },
	["hi"] = { 6.2195, 12.85, 1.9 },
	["areas"] = {
		[8] = 112.106,
		[9] = 9.353
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 12.4, 0 },
			["size"] = { 12.439, 0.8, 3.8 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["radius"] = 46.5
}
v1.sockets = {}
return v1