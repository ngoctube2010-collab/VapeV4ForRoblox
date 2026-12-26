local v1 = {
	["name"] = "ZipPylon",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 328,
	["hash"] = "05bb5de1ca04cf3b",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8A8C86",
		"2A2A2C",
		"B8913A",
		"585B55",
		"A2A39C",
		"6C6E69",
		"4E5257",
		"8E6E2C",
		"36393D",
		"3A3A3C"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Deck",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 58,
	["triangles"] = 64,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.005, 0, -4.005 },
	["hi"] = { 3.005, 1.7, 8 },
	["areas"] = {
		87.588,
		26,
		1.71,
		9.63,
		45.55,
		18.945
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.75, 0 },
			["size"] = { 6, 1.5, 8 }
		},
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				0.75,
				6,
				-1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				-1
			},
			["size"] = { 4, 1.5, 4 }
		}
	}
}
local v4 = {
	["name"] = "Poles",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 188,
	["triangles"] = 264,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.85, 0, 0 },
	["hi"] = { 3.85, 10.4, 1.7 },
	["areas"] = {
		[2] = 1.776,
		[3] = 8.24,
		[6] = 5.604,
		[7] = 30.784,
		[8] = 14.059,
		[9] = 11.505,
		[10] = 0.929
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { -3.35, 5.2, 1.2 },
			["size"] = { 0.4, 10.4, 0.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 3.35, 5.2, 1.2 },
			["size"] = { 0.4, 10.4, 0.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, 10.15, 1.2 },
			["size"] = { 7.3, 0.5, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { -3.35, 0.25, 1.2 },
			["size"] = { 1, 0.5, 1 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 3.35, 0.25, 1.2 },
			["size"] = { 1, 0.5, 1 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["CableY"] = 9,
	["DeckY"] = 1.5,
	["FitDeckDeck"] = nil,
	["FitStairRampQ1"] = nil,
	["FitStairRampQ2"] = nil,
	["FitStairRampQ3"] = nil,
	["FitDeckDeck"] = {
		0,
		1.5,
		0.05,
		0,
		5.6,
		7,
		7.7
	},
	["FitStairRampQ1"] = {
		0,
		0.375,
		7,
		180,
		3.6,
		7,
		1.3
	},
	["FitStairRampQ2"] = {
		0,
		0.75,
		6,
		180,
		3.6,
		7,
		1.3
	},
	["FitStairRampQ3"] = {
		0,
		1.125,
		5,
		180,
		3.6,
		7,
		1.3
	}
}
v1.sockets = {
	{
		["name"] = "Landing",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.5,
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