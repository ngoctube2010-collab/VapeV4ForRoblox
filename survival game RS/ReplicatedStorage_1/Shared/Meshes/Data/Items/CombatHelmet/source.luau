local v1 = {
	["name"] = "CombatHelmet",
	["group"] = "Items",
	["class"] = "armour",
	["triangles"] = 442,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"727A52",
		"5E6541",
		"26282A",
		"3A3D41",
		"474D33",
		"3E432D"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shell",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 243,
	["triangles"] = 442,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.8466, -0.72, -0.9166 },
	["hi"] = { 0.8446, 0.92, 0.8881 },
	["areas"] = {
		0.73,
		6.812,
		1.167,
		0.549,
		0.254,
		0.517
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.42, 0 },
			["size"] = { 1.56, 0.84, 1.66 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0, 0.42 },
			["size"] = { 1.48, 0.7, 0.82 }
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