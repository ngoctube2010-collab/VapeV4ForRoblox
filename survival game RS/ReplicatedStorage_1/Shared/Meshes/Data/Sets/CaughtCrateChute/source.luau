local v1 = {
	["name"] = "CaughtCrateChute",
	["group"] = "Sets",
	["class"] = "kit",
	["triangles"] = 274,
	["hash"] = "36a892a142cc89eb",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"ECEBE6",
		"BDBCB6",
		"D9D6CC",
		"C8312C",
		"8E2420",
		"2A2A2A",
		"C9BFA6"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Canopy",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 204,
	["triangles"] = 178,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -7.6171, 28.1554, -7.6164 },
	["hi"] = { 7.6152, 32.2685, 7.6159 },
	["areas"] = {
		96.935,
		95.446,
		16.546,
		96.935,
		95.446,
		1.08
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 31.5, 0 },
			["size"] = { 5.04, 0.5, 5.04 }
		}
	}
}
local v4 = {
	["name"] = "Lines",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 64,
	["triangles"] = 96,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.9564, 22.9508, -6.9594 },
	["hi"] = { 6.9625, 31.0247, 6.9612 },
	["areas"] = {
		[7] = 37.448
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 26, 0 },
			["size"] = { 0.2, 0.2, 0.2 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {}
return v1