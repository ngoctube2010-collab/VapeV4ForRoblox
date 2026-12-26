local v1 = {
	["name"] = "Reeds",
	["group"] = "Nature",
	["class"] = "bush",
	["triangles"] = 290,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = { "FFFFF0", "5E4230", "C4C8C0" },
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Stalks",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 141,
	["triangles"] = 226,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.7651, -0.4053, -1.7924 },
	["hi"] = { 1.6945, 5.9644, 1.8853 },
	["areas"] = {
		[1] = 22.7,
		[3] = 4.048
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				1,
				0,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 2.8, 1, 1 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				3.9,
				0,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 3, 0.28, 0.28 }
		}
	}
}
local v4 = {
	["name"] = "Heads",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 40,
	["triangles"] = 64,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.0781, 2.9488, -0.9336 },
	["hi"] = { 0.396, 4.4053, 0.6763 },
	["areas"] = {
		[2] = 3.272
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0.202,
				3.862,
				0.489,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 1, 0.48, 0.48 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.908,
				3.419,
				0.104,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 1, 0.48, 0.48 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.222,
				3.89,
				-0.743,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 1, 0.48, 0.48 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.068,
				3.893,
				-0.632,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 1, 0.48, 0.48 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 5.96
}
v1.sockets = {
	{
		["name"] = "Pick",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			6.3638,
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