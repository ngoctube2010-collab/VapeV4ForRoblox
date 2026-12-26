local v1 = {
	["name"] = "Honeycomb",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 1004,
	["hash"] = "ce41f164db36407f",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"A34D0D",
		"B3641B",
		"7B3107",
		"8B3C0A",
		"A3480A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Comb",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 540,
	["triangles"] = 916,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.282, 0.3117, -0.1703 },
	["hi"] = { 0.2896, 0.7229, 0.1703 },
	["areas"] = { 0.627, 0.23, 0.164 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.52,
				0,
				0.9397,
				0,
				0.342,
				0,
				1,
				0,
				-0.342,
				0,
				0.9397
			},
			["size"] = { 0.56, 0.4, 0.16 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0.53,
				0,
				0.9397,
				0,
				0.342,
				0,
				1,
				0,
				-0.342,
				0,
				0.9397
			},
			["size"] = { 0.46, 0.3, 0.2 }
		}
	}
}
local v4 = {
	["name"] = "Honey",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 88,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { 0.0595, 0.277, -0.1537 },
	["hi"] = { 0.1221, 0.4324, -0.0823 },
	["areas"] = {
		[5] = 0.028
	},
	["prims"] = {
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0.094, 0.31, -0.109 },
			["size"] = { 0.07, 0.07, 0.07 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Grip",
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
	},
	{
		["name"] = "Support",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			-0.3,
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
		["name"] = "Mouth",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.73,
			0,
			1,
			0,
			0,
			0,
			0,
			-1,
			0,
			1,
			0
		}
	},
	{
		["name"] = "Head",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.73,
			-0.15,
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