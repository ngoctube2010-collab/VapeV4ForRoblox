local v1 = {
	["name"] = "HazardTrim",
	["group"] = "Construct",
	["class"] = "dressing",
	["triangles"] = 40,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"FFB000",
		"17181A",
		"5E5F5C",
		"8E8F8C"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Trim",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 34,
	["triangles"] = 40,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -12, 0, -2 },
	["hi"] = { 12, 6, 0 },
	["areas"] = {
		61.134,
		61.264,
		225.362,
		52.963
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 3, -1 },
			["size"] = { 24, 6, 2 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["length"] = 24,
	["height"] = 6,
	["depth"] = 2,
	["period"] = 6
}
v1.sockets = {}
return v1