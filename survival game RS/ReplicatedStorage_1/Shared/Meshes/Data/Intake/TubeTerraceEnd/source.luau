local v1 = {
	["name"] = "TubeTerraceEnd",
	["group"] = "Intake",
	["class"] = "kit",
	["triangles"] = 396,
	["hash"] = "e68d42bfdffd0112",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E5F5C",
		"3B3F44",
		"4B4C4A",
		"17181A",
		"FFB000",
		"565B62"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Return",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 168,
	["triangles"] = 264,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.7, 0, -2.1 },
	["hi"] = { 0.7, 15.2, 2.1 },
	["areas"] = { 157.277, 17.299, 5.4 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 7.3, 0 },
			["size"] = { 1.2, 14.6, 4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 14.9, 0 },
			["size"] = { 1.4, 0.6, 4.2 }
		}
	}
}
local v4 = {
	["name"] = "Trim",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 98,
	["triangles"] = 132,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.69, 0, -2.06 },
	["hi"] = { 0.69, 14.4, -1.75 },
	["areas"] = {
		[4] = 1.3,
		[5] = 1.3,
		[6] = 25.412
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 1.6, -1.9 },
			["size"] = { 1.2, 3.2, 0.2 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {}
return v1