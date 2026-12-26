local v1 = {
	["name"] = "PitLowWall",
	["group"] = "Pit",
	["class"] = "kit",
	["triangles"] = 368,
	["hash"] = "5c5c38492b999bad",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E5F5C",
		"7D7C76",
		"17181A",
		"E0A21A",
		"4E4F4C",
		"2B2A26",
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
	["vertices"] = 216,
	["triangles"] = 172,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6, 0, -1.171 },
	["hi"] = { 6, 3.85, 1.171 },
	["areas"] = {
		43.99,
		117.762,
		9.26,
		6.628,
		2.322,
		2.52
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.3, 0 },
			["size"] = { 12, 0.6, 2.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 2.15, 0 },
			["size"] = { 12, 3.4, 2 }
		}
	}
}
local v4 = {
	["name"] = "Cap",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 112,
	["triangles"] = 196,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.05, 3.7, -0.75 },
	["hi"] = { 6.05, 4.26, 0.75 },
	["areas"] = {
		[7] = 42.64,
		[8] = 1.307
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 3.85, 0 },
			["size"] = { 12.1, 0.3, 1.5 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {}
return v1