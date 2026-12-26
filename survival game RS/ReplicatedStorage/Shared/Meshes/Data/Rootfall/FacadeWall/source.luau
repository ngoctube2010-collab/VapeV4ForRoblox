local v1 = {
	["name"] = "FacadeWall",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 610,
	["hash"] = "44dd5aa9d0660609",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7A4535",
		"5E3428",
		"A39684",
		"8E5843",
		"6C6E69",
		"8A8C86",
		"A2A39C",
		"585B55",
		"7A4B34",
		"3E7A3A",
		"4E8A44",
		"2F5E2E"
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
	["vertices"] = 316,
	["triangles"] = 358,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -7.05, 0, -1.05 },
	["hi"] = { 7.05, 9.012, 1.05 },
	["areas"] = {
		302.64,
		10.56,
		8.016,
		13.2,
		48.888,
		65.529,
		125.556,
		4.59
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 3, 0 },
			["size"] = { 14, 6, 1.8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -5.8, 7.5, 0 },
			["size"] = { 2.4, 3, 1.8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 7.5, 0 },
			["size"] = { 3.6, 3, 1.8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 5.8, 6.9, 0 },
			["size"] = { 2.4, 1.8, 1.8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -3.2, 8.7, 0 },
			["size"] = { 2.8, 0.6, 1.8 }
		}
	}
}
local v4 = {
	["name"] = "Dressing",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 168,
	["triangles"] = 252,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -7.1034, -0.082, -2.7057 },
	["hi"] = { 6.5897, 9.3524, 1.05 },
	["areas"] = {
		[1] = 4.314,
		[2] = 2.876,
		[5] = 5.88,
		[9] = 1.98,
		[10] = 16.657,
		[11] = 2.343,
		[12] = 2.991
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 9,
			["cframe"] = { 5.85, 8.4, 0 },
			["size"] = { 1.7, 1.2, 0.8 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["sink"] = 0.4
}
v1.sockets = {}
return v1