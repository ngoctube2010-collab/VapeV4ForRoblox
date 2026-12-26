local v1 = {
	["name"] = "ZipLanding",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 244,
	["hash"] = "3cf31991613fa91b",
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
	["vertices"] = 36,
	["triangles"] = 32,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3, -0.5, -3 },
	["hi"] = { 3, 0.014, 3 },
	["areas"] = { 83.151, 4.77, 1.518 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.25, 0 },
			["size"] = { 6, 0.5, 6 }
		}
	}
}
local v4 = {
	["name"] = "Rails",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 116,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.13, -3.2, -2.5625 },
	["hi"] = { 3.13, 3.6, 3 },
	["areas"] = {
		[2] = 27.19,
		[3] = 5.875,
		[4] = 1.872
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-3,
				1.8,
				1.44,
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
			["size"] = { 0.3, 3.6, 2.88 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				3,
				1.8,
				1.44,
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
			["size"] = { 0.3, 3.6, 2.88 }
		}
	}
}
local v5 = {
	["name"] = "Gallows",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 68,
	["triangles"] = 96,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.3, 0, 0 },
	["hi"] = { 3.3, 8.9, 1.45 },
	["areas"] = {
		[1] = 6.235,
		[2] = 28.416,
		[5] = 12.758,
		[6] = 0.929,
		[7] = 1.776
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 3, 4.45, 1.2 },
			["size"] = { 0.4, 8.9, 0.4 }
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
		0.025,
		0,
		5.4,
		7,
		5.85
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
		["name"] = "Landing",
		["joint"] = nil,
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
	}
}
return v1