local v1 = {
	["name"] = "BlowDart",
	["group"] = "Items",
	["class"] = "ammo",
	["triangles"] = 119,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"B4A688",
		"D8CCB0",
		"E2D8C2",
		"B8AC92",
		"8E7850"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Dart",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 64,
	["triangles"] = 119,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0367, -0.0369, -0.5 },
	["hi"] = { 0.0373, 0.0405, 0.0089 },
	["areas"] = {
		0.02,
		0.018,
		0.019,
		0.008,
		0.01
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0, -0.08 },
			["size"] = { 0.07, 0.07, 0.16 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0, -0.33 },
			["size"] = { 0.03, 0.03, 0.34 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Nock",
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