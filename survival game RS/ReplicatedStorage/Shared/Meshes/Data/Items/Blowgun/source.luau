local v1 = {
	["name"] = "Blowgun",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 1208,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"C0A66C",
		"8A7248",
		"4F3A28",
		"121417",
		"B8AC92",
		"E2D8C2",
		"B49A6A",
		"8A6646",
		"684A32"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Tube",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 650,
	["triangles"] = 1208,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0831, -0.0831, -2.984 },
	["hi"] = { 0.0831, 0.0896, 0.424 },
	["areas"] = {
		1.149,
		0.127,
		0.121,
		0.028,
		0.082,
		0.007,
		0.574,
		0.214,
		0.105
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0,
				-1.28,
				0,
				0,
				-1,
				0,
				1,
				0,
				1,
				0,
				0
			},
			["size"] = { 3.4, 0.116, 0.116 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["length"] = 3.4,
	["bore"] = 0.042,
	["mouth"] = 0.42,
	["muzzle"] = -2.98
}
v1.sockets = {
	{
		["name"] = "Grip",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			0,
			-1,
			0,
			0,
			0,
			0,
			-1,
			0,
			-1,
			0
		}
	},
	{
		["name"] = "Support",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-0.72,
			-1,
			0,
			0,
			0,
			0,
			-1,
			0,
			-1,
			0
		}
	},
	{
		["name"] = "Mouth",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			0.42,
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
		["name"] = "Muzzle",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-2.98,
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
		["name"] = "Load",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			0.36,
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