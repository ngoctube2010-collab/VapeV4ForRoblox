local v1 = {
	["name"] = "ZipGantry",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 274,
	["hash"] = "02d5a03dfd332759",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"36393D",
		"4E5257",
		"B8913A",
		"7A4B34",
		"8E6E2C",
		"3A3A3C",
		"6A6E72",
		"2A2A2C"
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
	["vertices"] = 32,
	["triangles"] = 30,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.2, -0.5, -1.5 },
	["hi"] = { 2.2, 0.014, 3 },
	["areas"] = { 47.868, 2.664, 1.102 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.25, 0.75 },
			["size"] = { 4.4, 0.5, 4.5 }
		}
	}
}
local v4 = {
	["name"] = "Rails",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 64,
	["triangles"] = 92,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.38, -3.2, -1.1791 },
	["hi"] = { 2.38, 3.6, 3 },
	["areas"] = {
		[2] = 18.749,
		[3] = 4.403,
		[4] = 1.872
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-2.25,
				1.55,
				1.84,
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
			["size"] = { 0.26, 4.1, 2.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				2.25,
				1.55,
				1.84,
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
			["size"] = { 0.26, 4.1, 2.08 }
		}
	}
}
local v5 = {
	["name"] = "Gallows",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 116,
	["triangles"] = 152,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.52, 0, -0.5 },
	["hi"] = { 2.52, 8.9, 1.12 },
	["areas"] = {
		[1] = 7.566,
		[2] = 26.335,
		[3] = 2.9,
		[5] = 9.783,
		[6] = 0.641,
		[7] = 0.333,
		[8] = 3.001
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -2.2, 4.45, 0.8 },
			["size"] = { 0.4, 8.9, 0.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 2.2, 4.45, 0.8 },
			["size"] = { 0.4, 8.9, 0.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 8.65, 0.8 },
			["size"] = { 5, 0.5, 0.5 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["CableY"] = 7.5,
	["FootprintZ"] = 3,
	["FitDeckDeck"] = nil,
	["FitDoorGap"] = nil,
	["FitDeckDeck"] = {
		0,
		0,
		2.05,
		0,
		3.8,
		7,
		1.8
	},
	["FitDoorGap"] = {
		0,
		0,
		2.6,
		0,
		4,
		7,
		0.7
	}
}
v1.sockets = {
	{
		["name"] = "Handle",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			7,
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