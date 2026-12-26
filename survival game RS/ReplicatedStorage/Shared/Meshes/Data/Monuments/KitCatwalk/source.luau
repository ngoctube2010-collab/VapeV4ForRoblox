local v1 = {
	["name"] = "KitCatwalk",
	["group"] = "Monuments",
	["class"] = "ruin",
	["triangles"] = 1008,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3F4347",
		"5C6166",
		"7A4B34",
		"B8902F",
		"5C3826"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Deck",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 352,
	["triangles"] = 616,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.15, -0.57, -12 },
	["hi"] = { 3.15, 0, 12 },
	["areas"] = {
		[2] = 180.811,
		[3] = 9.328
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.25, 0 },
			["size"] = { 6, 0.5, 24 }
		}
	}
}
local v4 = {
	["name"] = "Rails",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 224,
	["triangles"] = 392,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.16, 0, -12 },
	["hi"] = { 3.16, 3.68, 12 },
	["areas"] = {
		[1] = 27.033,
		[4] = 27.441,
		[5] = 23.577
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -3.06, 1.8, 0 },
			["size"] = { 0.3, 3.6, 24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 3.06, 1.8, 0 },
			["size"] = { 0.3, 3.6, 24 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "end_a",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-12,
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
		["name"] = "end_b",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			12,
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