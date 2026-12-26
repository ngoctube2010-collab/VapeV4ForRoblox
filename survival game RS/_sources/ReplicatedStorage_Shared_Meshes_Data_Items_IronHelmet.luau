local v1 = {
	["name"] = "IronHelmet",
	["group"] = "Items",
	["class"] = "armour",
	["triangles"] = 352,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"585D64",
		"737980",
		"16181B",
		"3C4046",
		"CDD2D7"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 200,
	["triangles"] = 352,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.77, -0.68, -0.84 },
	["hi"] = { 0.77, 0.84, 0.77 },
	["areas"] = {
		11.777,
		3.292,
		0.443,
		5.782,
		0.063
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.03, 0 },
			["size"] = { 1.48, 1.3, 1.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.73, 0 },
			["size"] = { 1.3, 0.22, 1.3 }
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