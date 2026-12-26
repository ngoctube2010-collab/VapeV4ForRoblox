local v1 = {
	["name"] = "ZipTrolley",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 106,
	["hash"] = "0ae68bef43fdcb28",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"36393D",
		"4E5257",
		"B8913A",
		"6A6E72",
		"2A2A2C"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Trolley",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 76,
	["triangles"] = 106,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.65, -0.12, -0.5 },
	["hi"] = { 1.65, 1.27, 0.5 },
	["areas"] = {
		0.71,
		4.155,
		1.416,
		0.358,
		1.574
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.75, 0 },
			["size"] = { 0.4, 0.9, 1 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["CableOver"] = 0.5,
	["RootUnder"] = 3
}
v1.sockets = {}
return v1