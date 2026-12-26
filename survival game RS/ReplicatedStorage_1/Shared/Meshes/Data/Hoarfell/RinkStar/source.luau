local v1 = {
	["name"] = "RinkStar",
	["group"] = "Hoarfell",
	["class"] = "set",
	["triangles"] = 524,
	["hash"] = "c3304e60790a0a7e",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7FAFC6",
		"9CC8DC",
		"D98AB5",
		"BFE3F0",
		"FAEEF4",
		"DDB0CA",
		"F1D3E3"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Base",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 100,
	["triangles"] = 198,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.2531, 0, -2.369 },
	["hi"] = { 2.2531, 0.9, 1.9166 },
	["areas"] = {
		17.266,
		15.097,
		12.048,
		9.73,
		7.656
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0.45,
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
			["size"] = { 0.9, 3.4, 3.4 }
		}
	}
}
local v4 = {
	["name"] = "Body",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 176,
	["triangles"] = 326,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.9497, 0.8542, -0.8695 },
	["hi"] = { 1.9497, 5.75, 0.9114 },
	["areas"] = {
		[3] = 6.496,
		[5] = 0.743,
		[6] = 14.996,
		[7] = 10.881
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 1.9, 0 },
			["size"] = { 0.75, 2, 0.65 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 3.9, 0 },
			["size"] = { 3.9, 3.7, 0.95 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Top",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			5.75,
			0,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}
	}
}
return v1