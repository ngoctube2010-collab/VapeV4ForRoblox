local v1 = {
	["name"] = "WaterTrough",
	["group"] = "Deployables",
	["class"] = "deployable",
	["triangles"] = 784,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"4A3626",
		"5A4230",
		"3E2E22",
		"9A7A56",
		"A08060",
		"7E6246",
		"4A3828",
		"8A6C4C",
		"B49A6A",
		"5E5B55",
		"7E7A72",
		"6C6860",
		"5A9096"
	},
	["joints"] = {
		{
			["name"] = "Water",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				1.08,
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
}
local v2 = {}
local v3 = {
	["name"] = "Trough",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 524,
	["triangles"] = 740,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.87, -0.014, -1.1415 },
	["hi"] = { 3, 1.2487, 1.1742 },
	["areas"] = {
		27.685,
		21.336,
		21.33,
		2.587,
		10.761,
		4.136,
		14.424,
		0.107,
		0.097,
		1.188,
		2.397,
		1.409
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.31, 0 },
			["size"] = { 5.68, 0.38, 1.668 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.86, -0.659 },
			["size"] = { 5.68, 0.72, 0.158 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.86, 0.659 },
			["size"] = { 5.68, 0.72, 0.158 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -2.67, 0.86, 0 },
			["size"] = { 0.34, 0.72, 1.16 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 2.67, 0.86, 0 },
			["size"] = { 0.34, 0.72, 1.16 }
		}
	}
}
local v4 = {
	["name"] = "Water",
	["joint"] = "Water",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 35,
	["triangles"] = 44,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.49, -0.04, -0.57 },
	["hi"] = { 2.49, 0, 0.57 },
	["areas"] = {
		[13] = 17.472
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 13,
			["cframe"] = { 0, -0.02, 0 },
			["size"] = { 4.98, 0.04, 1.14 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["waterEmpty"] = -0.55
}
v1.sockets = {
	{
		["name"] = "Fill",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.08,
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
		["name"] = "Prompt",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.62,
			-0.88,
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
		["name"] = "Drink1",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			-1.8,
			0,
			-1.64,
			-1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			-1
		}
	},
	{
		["name"] = "Drink2",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			-0.6,
			0,
			-1.64,
			-1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			-1
		}
	},
	{
		["name"] = "Drink3",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0.6,
			0,
			-1.64,
			-1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			-1
		}
	},
	{
		["name"] = "Drink4",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			1.8,
			0,
			-1.64,
			-1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			-1
		}
	}
}
return v1