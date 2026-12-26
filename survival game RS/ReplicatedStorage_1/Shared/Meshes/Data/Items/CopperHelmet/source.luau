local v1 = {
	["name"] = "CopperHelmet",
	["group"] = "Items",
	["class"] = "armour",
	["triangles"] = 340,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"C2703A",
		"B0602F",
		"7A3E22",
		"EBA36A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 184,
	["triangles"] = 340,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.76, -0.5, -0.84 },
	["hi"] = { 0.76, 0.78, 0.7021 },
	["areas"] = {
		0.272,
		6.222,
		4.242,
		0.064
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.4, 0 },
			["size"] = { 1.5, 0.8, 1.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, -0.2, -0.3 },
			["size"] = { 1.5, 0.6, 0.2 }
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