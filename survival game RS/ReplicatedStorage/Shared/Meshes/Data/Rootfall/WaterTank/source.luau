local v1 = {
	["name"] = "WaterTank",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 592,
	["hash"] = "41acbebd81ffb3d9",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"4E5257",
		"36393D",
		"6E5038",
		"7B7166",
		"7A4B34",
		"5C3826",
		"B8322B",
		"9A2A24",
		"4E3A2A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Legs",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 64,
	["triangles"] = 96,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3, 0, -3 },
	["hi"] = { 3, 3.6, 3 },
	["areas"] = { 30.8, 6.656 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -2.6, 1.8, -2.6 },
			["size"] = { 0.5, 3.6, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -2.6, 1.8, 2.6 },
			["size"] = { 0.5, 3.6, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 2.6, 1.8, -2.6 },
			["size"] = { 0.5, 3.6, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 2.6, 1.8, 2.6 },
			["size"] = { 0.5, 3.6, 0.5 }
		}
	}
}
local v4 = {
	["name"] = "Tank",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 208,
	["triangles"] = 292,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.4001, 3.6, -3.4001 },
	["hi"] = { 3.4001, 10.712, 3.4001 },
	["areas"] = {
		[3] = 219.309,
		[4] = 23.75,
		[5] = 18.133,
		[6] = 18.133,
		[9] = 19.41
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				7.15,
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
			["size"] = { 7.1, 6.683, 6.683 }
		}
	}
}
local v5 = {
	["name"] = "Frame",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 136,
	["triangles"] = 204,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.5917, 0.3456, -3.05 },
	["hi"] = { 3.05, 10.05, 3.05 },
	["areas"] = {
		[2] = 42.64,
		[5] = 18.219,
		[7] = 19.1,
		[8] = 6.36
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 3.35, -2.85 },
			["size"] = { 5.7, 0.5, 0.4 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["FitDeckPlatform"] = {
		0,
		10.7,
		-2.05,
		0,
		2.8,
		7,
		1.1
	}
}
v1.sockets = {
	{
		["name"] = "Cache",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			10.7,
			0.3,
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