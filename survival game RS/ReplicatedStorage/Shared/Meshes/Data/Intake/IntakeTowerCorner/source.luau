local v1 = {
	["name"] = "IntakeTowerCorner",
	["group"] = "Intake",
	["class"] = "structure",
	["triangles"] = 1790,
	["hash"] = "4490e230f72fd74b",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E5F5C",
		"4B4C4A",
		"3B3F44",
		"565B62",
		"8E8F8C",
		"26292D",
		"4A4E54",
		"D9DDE0"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shaft",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 288,
	["triangles"] = 434,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -5.025, -8, -5.025 },
	["hi"] = { 5, 56, 5 },
	["areas"] = { 2731.029, 37.704 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 19, 0 },
			["size"] = { 10, 54, 10 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 51.3, 0 },
			["size"] = { 9.4, 9.4, 9.4 }
		}
	}
}
local v4 = {
	["name"] = "Head",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 272,
	["triangles"] = 480,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.06, 46, -6.06 },
	["hi"] = { 6.06, 66.28, 6.06 },
	["areas"] = {
		[1] = 4.109,
		[3] = 616.923,
		[4] = 84.064,
		[5] = 543.123,
		[6] = 23.076
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 46.3, 0 },
			["size"] = { 10.6, 0.6, 10.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, 60, 0 },
			["size"] = { 10.6, 8, 10.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 65, 0 },
			["size"] = { 12, 2, 12 }
		}
	}
}
local v5 = {
	["name"] = "Lamps",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 488,
	["triangles"] = 876,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -8.0425, 62.0787, -8.0425 },
	["hi"] = { 0.9, 66.3, 0.9 },
	["areas"] = {
		[3] = 32.404,
		[4] = 20.939,
		[7] = 7.728,
		[8] = 10.392
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-6.576,
				63.1,
				-4.313,
				0.7071,
				-0.2336,
				0.6674,
				0,
				0.9439,
				0.3304,
				-0.7071,
				-0.2336,
				0.6674
			},
			["size"] = { 2.2, 1.6, 1.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-4.313,
				63.1,
				-6.576,
				0.7071,
				-0.2336,
				0.6674,
				0,
				0.9439,
				0.3304,
				-0.7071,
				-0.2336,
				0.6674
			},
			["size"] = { 2.2, 1.6, 1.2 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["height"] = 64,
	["corner"] = 1
}
v1.sockets = {
	{
		["name"] = "Aviation",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			66.75,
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