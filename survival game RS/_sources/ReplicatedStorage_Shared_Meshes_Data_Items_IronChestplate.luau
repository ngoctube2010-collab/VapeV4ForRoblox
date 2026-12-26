local v1 = {
	["name"] = "IronChestplate",
	["group"] = "Items",
	["class"] = "armour",
	["triangles"] = 576,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3C4046",
		"585D64",
		"CDD2D7",
		"737980",
		"7A4B34"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 320,
	["triangles"] = 576,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.7759, -1.02, -0.72 },
	["hi"] = { 1.7759, 1.235, 0.66 },
	["areas"] = {
		16.287,
		27.094,
		0.154,
		7.984,
		7.556
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.12, 0 },
			["size"] = { 2.2, 1.72, 1.32 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, -0.87, 0 },
			["size"] = { 2.2, 0.3, 1.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 1.4, 0.88, 0 },
			["size"] = { 0.7, 0.4, 1.12 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -1.4, 0.88, 0 },
			["size"] = { 0.7, 0.4, 1.12 }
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