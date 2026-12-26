local v1 = {
	["name"] = "MorphineSyrette",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 420,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"A9ADAE",
		"7E8284",
		"A98F58",
		"D8D2B8",
		"3B3A34",
		"6E2F2A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Tube",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 176,
	["triangles"] = 328,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.145, 0.285, -0.62 },
	["hi"] = { 0.1324, 0.555, -0.07 },
	["areas"] = {
		0.424,
		0.347,
		0.04,
		0.084,
		0.022
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.42,
				-0.33,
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
			["size"] = { 0.42, 0.257, 0.257 }
		}
	}
}
local v4 = {
	["name"] = "Needle",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 92,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0483, 0.3717, -0.92 },
	["hi"] = { 0.0483, 0.4683, -0.62 },
	["areas"] = {
		[6] = 0.103
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				0.42,
				-0.77,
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
			["size"] = { 0.3, 0.098, 0.098 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Grip",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			-1,
			-1,
			0,
			0
		}
	},
	{
		["name"] = "Support",
		["frame"] = nil,
		["frame"] = {
			0,
			0.42,
			-0.84,
			0,
			1,
			0,
			0,
			0,
			-1,
			-1,
			0,
			0
		}
	},
	{
		["name"] = "Tail",
		["frame"] = nil,
		["frame"] = {
			0,
			0.42,
			-0.94,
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