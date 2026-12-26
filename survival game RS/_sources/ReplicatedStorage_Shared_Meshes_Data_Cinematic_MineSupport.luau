local v1 = {
	["name"] = "MineSupport",
	["group"] = "Cinematic",
	["class"] = "set",
	["triangles"] = 1352,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"6F6A63",
		"55514B",
		"665040",
		"7A6248",
		"2E2B28",
		"503F30",
		"4A4642",
		"A48660"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Support",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 768,
	["triangles"] = 1352,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.1867, 0, -6.0336 },
	["hi"] = { 1.1867, 14.05, 6.0336 },
	["areas"] = {
		23.446,
		10.852,
		221.123,
		29.594,
		49.495,
		45.656,
		2.56,
		6.296
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.25,
				-4.936,
				0.9945,
				0,
				-0.1045,
				0,
				1,
				0,
				0.1045,
				0,
				0.9945
			},
			["size"] = { 2.2, 0.5, 2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				6.4,
				-4.668,
				1,
				0,
				0,
				0,
				0.999,
				-0.0454,
				0,
				0.0454,
				0.999
			},
			["size"] = { 1.6, 11.812, 1.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				11.025,
				-2.759,
				-1,
				0,
				0,
				0,
				0.6243,
				-0.7811,
				0,
				-0.7811,
				-0.6243
			},
			["size"] = { 0.85, 0.85, 3.592 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.25,
				4.936,
				0.9945,
				0,
				0.1045,
				0,
				1,
				0,
				-0.1045,
				0,
				0.9945
			},
			["size"] = { 2.2, 0.5, 2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				6.4,
				4.668,
				1,
				0,
				0,
				0,
				0.999,
				0.0454,
				0,
				-0.0454,
				0.999
			},
			["size"] = { 1.6, 11.812, 1.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				11.025,
				2.759,
				1,
				0,
				0,
				0,
				0.6243,
				-0.7811,
				0,
				0.7811,
				0.6243
			},
			["size"] = { 0.85, 0.85, 3.592 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 13, 0 },
			["size"] = { 1.6, 1.4, 11.8 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Lantern",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			11.74,
			1.2,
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