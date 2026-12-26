local v1 = {
	["name"] = "VenomDart",
	["group"] = "Items",
	["class"] = "ammo",
	["triangles"] = 172,
	["hash"] = "da4a80b81473fd7f",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"6BCB5A",
		"3F8A34",
		"E6DBC0",
		"2F5A2A",
		"1C1D20"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Dart",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 92,
	["triangles"] = 172,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0591, -0.0591, -0.5 },
	["hi"] = { 0.0591, 0.0591, 0.002 },
	["areas"] = {
		0.063,
		0.011,
		0.029,
		0.015,
		0.024
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, -0.09 },
			["size"] = { 0.102, 0.102, 0.18 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0, -0.34 },
			["size"] = { 0.04, 0.04, 0.32 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Nock",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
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
	},
	{
		["name"] = "Tail",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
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
	},
	{
		["name"] = "Grip",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-0.16,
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
	},
	{
		["name"] = "Tip",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-0.5,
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