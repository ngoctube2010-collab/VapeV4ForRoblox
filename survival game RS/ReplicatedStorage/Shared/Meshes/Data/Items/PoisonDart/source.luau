local v1 = {
	["name"] = "PoisonDart",
	["group"] = "Items",
	["class"] = "ammo",
	["triangles"] = 113,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"7E2A20",
		"B23A2A",
		"E2D8C2",
		"2F4A24",
		"2E2622"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Dart",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 61,
	["triangles"] = 113,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0478, -0.0486, -0.5 },
	["hi"] = { 0.0444, 0.0475, 0.0067 },
	["areas"] = {
		0.022,
		0.017,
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