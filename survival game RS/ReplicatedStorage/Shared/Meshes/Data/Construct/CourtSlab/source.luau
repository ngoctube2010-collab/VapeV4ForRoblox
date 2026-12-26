local v1 = {
	["name"] = "CourtSlab",
	["group"] = "Construct",
	["class"] = "kit",
	["triangles"] = 564,
	["hash"] = "3a716204b23526f4",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E8F8C",
		"5E5F5C",
		"17181A",
		"E0A21A",
		"3B3F44",
		"565B62",
		"4E4F4C"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Slab",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 300,
	["triangles"] = 564,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -18.2087, -0.5, -8.7683 },
	["hi"] = { 18.2087, 0.03, 4.8449 },
	["areas"] = {
		445.629,
		49.204,
		22.033,
		9.371,
		39.725,
		14.042,
		3.716
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.25, -1.962 },
			["size"] = { 29.881, 0.5, 13.613 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				16.575,
				-0.25,
				-1.962,
				0,
				1,
				0,
				-1,
				0,
				0,
				0,
				0,
				1
			},
			["size"] = { 0.5, 3.268, 13.613 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-16.575,
				-0.25,
				-1.962,
				0,
				-1,
				0,
				1,
				0,
				0,
				0,
				0,
				1
			},
			["size"] = { 0.5, 3.268, 13.613 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["radius"] = 71
}
v1.sockets = {}
return v1