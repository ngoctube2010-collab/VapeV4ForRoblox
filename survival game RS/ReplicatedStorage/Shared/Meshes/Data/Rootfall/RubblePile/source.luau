local v1 = {
	["name"] = "RubblePile",
	["group"] = "Rootfall",
	["class"] = "kit",
	["triangles"] = 495,
	["hash"] = "697efd9d088a1700",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"9D9E99",
		"585B55",
		"8A8C86",
		"B1B2AC",
		"A2A39C",
		"6C6E69",
		"7A4B34",
		"7A4535",
		"5E3428",
		"3F6A36",
		"2F5530",
		"54803F",
		"5C3826"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Heap",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 73,
	["triangles"] = 134,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.0749, 0.0024, -3.9321 },
	["hi"] = { 4.4762, 5.9446, 4.238 },
	["areas"] = {
		59.553,
		87.467,
		86.615,
		27.169,
		43.864
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.3,
				1.2,
				0.2,
				0.9848,
				0,
				0.1736,
				0,
				1,
				0,
				-0.1736,
				0,
				0.9848
			},
			["size"] = { 7.4, 2.4, 7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				-0.4,
				3.25,
				-0.3,
				0.8172,
				0.0571,
				0.5736,
				-0.0196,
				0.9973,
				-0.0714,
				-0.5761,
				0.0471,
				0.816
			},
			["size"] = { 5.6, 2.2, 5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.5,
				5,
				0.4,
				0.3387,
				-0.0476,
				0.9397,
				0.0247,
				0.9988,
				0.0417,
				-0.9406,
				0.0091,
				0.3395
			},
			["size"] = { 3.4, 1.8, 3 }
		}
	}
}
local v4 = {
	["name"] = "Debris",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 242,
	["triangles"] = 361,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.806, 0.0134, -4.5716 },
	["hi"] = { 4.5074, 6.9593, 5.0364 },
	["areas"] = {
		[2] = 6.791,
		[3] = 3.63,
		[5] = 19.42,
		[6] = 41.927,
		[7] = 3.24,
		[8] = 2.767,
		[9] = 2.767,
		[10] = 3.589,
		[11] = 1.2,
		[12] = 1.359,
		[13] = 1.815
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				-1.1,
				1.6,
				-3.35,
				0.9781,
				0,
				0.2079,
				-0.1545,
				0.6691,
				0.7269,
				-0.1391,
				-0.7431,
				0.6545
			},
			["size"] = { 3.6, 0.5, 2.4 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["sink"] = 0.6
}
v1.sockets = {}
return v1