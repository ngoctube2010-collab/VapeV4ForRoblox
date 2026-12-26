local v1 = {
	["name"] = "CopperChestplate",
	["group"] = "Items",
	["class"] = "armour",
	["triangles"] = 456,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"B0602F",
		"C2703A",
		"684A32",
		"EBA36A",
		"8A6646"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 248,
	["triangles"] = 456,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.6447, -0.98, -0.72 },
	["hi"] = { 1.6447, 1.2086, 0.64 },
	["areas"] = {
		20.157,
		0.686,
		7.294,
		0.149,
		4.324
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.12, 0 },
			["size"] = { 2.1, 1.68, 1.22 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, -0.84, 0 },
			["size"] = { 2.16, 0.28, 1.3 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Grip",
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
		["name"] = "Support",
		["frame"] = nil,
		["frame"] = {
			0,
			-0.3,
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