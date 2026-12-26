local v1 = {
	["name"] = "TubePad",
	["group"] = "Intake",
	["class"] = "kit",
	["triangles"] = 592,
	["hash"] = "b1abb57aaf60e216",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3B3F44",
		"565B62",
		"4A4E54",
		"E9A413",
		"17181A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Pad",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 258,
	["triangles"] = 512,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.8812, 0, -3.8812 },
	["hi"] = { 3.8812, 0.6, 3.8812 },
	["areas"] = { 66.853, 5.826, 30.776 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.3,
				0,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 0.6, 7.781, 7.781 }
		}
	}
}
local v4 = {
	["name"] = "Paint",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 80,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.86, 0.1156, -3.86 },
	["hi"] = { 3.86, 0.3006, 3.86 },
	["areas"] = {
		[4] = 3.458,
		[5] = 3.458
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0.15,
				0,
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
			["size"] = { 0.3, 7.76, 7.76 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {}
return v1