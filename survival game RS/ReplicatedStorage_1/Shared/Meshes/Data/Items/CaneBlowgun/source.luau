local v1 = {
	["name"] = "CaneBlowgun",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 1052,
	["hash"] = "392f2b2089ae6455",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"CDB46E",
		"5E3D25",
		"E6DBC0",
		"4F9A45",
		"8E7A44",
		"1E1A16",
		"356B2F"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Tube",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 550,
	["triangles"] = 1052,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1099, -0.1156, -2.984 },
	["hi"] = { 0.1099, 0.1156, 0.424 },
	["areas"] = {
		1.679,
		0.231,
		0.192,
		0.657,
		0.284,
		0.056,
		0.428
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
			["size"] = { 3.4, 0.17, 0.17 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0,
				0,
				0.31,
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
			["size"] = { 0.22, 0.221, 0.221 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0,
				-2.88,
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
			["size"] = { 0.2, 0.221, 0.221 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0,
				-0.03,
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
			["size"] = { 0.42, 0.214, 0.214 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0,
				-0.72,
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
			["size"] = { 0.44, 0.214, 0.214 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["length"] = 3.4,
	["bore"] = 0.062,
	["mouth"] = 0.42,
	["muzzle"] = -2.98
}
v1.sockets = {
	{
		["name"] = "Grip",
		["joint"] = nil,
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
		["joint"] = nil,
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
		["joint"] = nil,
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
		["joint"] = nil,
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
		["joint"] = nil,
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