local v1 = {
	["name"] = "KitContainer",
	["group"] = "Monuments",
	["class"] = "ruin",
	["triangles"] = 1340,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5C3826",
		"7A4B34",
		"8A4F33",
		"3F4347",
		"5C6166",
		"B8902F"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 776,
	["triangles"] = 1340,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.2, -0.16, -12.32 },
	["hi"] = { 4.2, 8.15, 12.21 },
	["areas"] = {
		229.485,
		123.076,
		1604.576,
		439.921,
		15.778,
		3.859
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 4, 0 },
			["size"] = { 8, 8, 24 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "door",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-12.3,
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