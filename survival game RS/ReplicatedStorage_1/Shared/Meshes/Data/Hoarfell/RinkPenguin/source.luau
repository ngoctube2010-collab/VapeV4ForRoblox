local v1 = {
	["name"] = "RinkPenguin",
	["group"] = "Hoarfell",
	["class"] = "set",
	["triangles"] = 872,
	["hash"] = "5bb10e04d256cfec",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7FAFC6",
		"9CC8DC",
		"D4AA66",
		"BFE3F0",
		"EAF3F7",
		"92B8D0",
		"7196AE",
		"2E4757"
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
	["vertices"] = 80,
	["triangles"] = 116,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.6367, 0, -1.6367 },
	["hi"] = { 1.6367, 0.9, 1.6367 },
	["areas"] = {
		18.21,
		12.06,
		11.047,
		9.631,
		8.152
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
	["vertices"] = 418,
	["triangles"] = 756,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.6096, 0.8473, -1.4806 },
	["hi"] = { 1.6096, 5.25, 1.2423 },
	["areas"] = {
		[3] = 4.932,
		[5] = 15.416,
		[6] = 42.885,
		[7] = 10.91,
		[8] = 0.32
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0, 3.05, 0 },
			["size"] = { 2.1, 4.3, 1.8 }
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
			5.4,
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